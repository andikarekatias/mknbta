from django.shortcuts import render
from django.http import HttpResponse, HttpResponseRedirect
from django.conf import settings
from django.shortcuts import redirect
from django.contrib.auth.forms import UserCreationForm
from django.contrib import messages
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.contrib.auth import get_user_model
from django.contrib.auth.models import Group
from django.core.files import File
from django.templatetags.static import static
from django.contrib.staticfiles.storage import StaticFilesStorage
from django.contrib.staticfiles.utils import get_files


from .forms import UserForm, CategoryForm, PostForm, TrainForm, TestForm
from .models import Category, Posts, GnbResult, MkTest, MkTrain
from .filters import CatFilter
from .decorators import unauthenticated_user, allowed_users

import sklearn.datasets as skd
from sklearn.feature_extraction.text import CountVectorizer
from sklearn.feature_extraction.text import TfidfTransformer
from sklearn.naive_bayes import MultinomialNB
from sklearn import metrics
from sklearn.metrics import accuracy_score



# Create your views here.
User = get_user_model()

@login_required(login_url='login')
def index(request):
    users = User.objects.all()
    category = Category.objects.all()

    total_users = users.count()
    total_cat = category.count()

    context = {
        'users' : users,
        'category' : category,
        "mk_page_name" : "Dashboard",
        'total_users' : total_users,
        'total_cat' : total_cat
        }
    return render(request, 'dashboard/index.html', context)

@login_required(login_url='login')
@allowed_users(allowed_roles=['admin'])
def register(request):
    form = UserForm()

    if request.method == 'POST':
        form = UserForm(request.POST)
        if form.is_valid():
            user = form.save()
            group = Group.objects.get(name='editor')
            user.groups.add(group)
            username = form.cleaned_data.get('username')
            messages.success(request, 'Pengguna ' + username + ' Berhasil di tambahkan')

    context = {
        'form': form,
        "mk_page_name" : "Tambah Pengguna"
        }
    return render(request, 'admin/userform.html', context)

@login_required(login_url='login')
def updateUser(request, pk):
    users = User.objects.get(id=pk)
    form = UserForm(instance=users)

    if request.method == 'POST':
        form = UserForm(request.POST, instance=users)
        if form.is_valid():
            form.save()
            user = form.cleaned_data.get('username')
            messages.success(request, 'Pengguna ' + user + ' Berhasil di edit')

    context = {
        'form': form,
        "mk_page_name" : "Edit Pengguna" 
        }
    return render(request, 'admin/userform.html', context)

@login_required(login_url='login')
@allowed_users(allowed_roles=['admin'])
def deleteUser(request, pk):
    users = User.objects.get(id=pk)
    if request.method == 'POST':
        users.delete()
        return redirect('/dashboard/user')

    context = {
        'username' : users,
        "mk_page_name" : "Hapus Pengguna", 
        }
    return render(request, 'admin/delete.html', context)

@login_required(login_url='login')
@allowed_users(allowed_roles=['admin'])
def userPage(request):
    users = User.objects.all()  
    context = {
        "users" : users,
        "mk_page_name" : "Pengguna" 
        }
    return render(request, 'admin/user.html', context)

@unauthenticated_user
def loginPage(request):
    if request.method == 'POST':
        username = request.POST.get('username')
        password = request.POST.get('password')

        user = authenticate(request, username=username, password=password)

        if user is not None:
            login(request, user)
            return redirect('index')
        else:
            messages.info(request, 'Username atau password salah !!!')

    context = {}
    return render(request, 'admin/login.html', context)

def logoutUser(request):
    logout(request)
    messages.info(request, 'Berhasil Keluar ')
    return redirect('/')

def mk404Page(request, exception):
    context = {
        "mk_page_name" : "404", 
        }
    return render(request, 'inc/404.html', context)

@login_required(login_url='login')
def classificationPage(request):
    #Load data
    categories = ['kepri','tanjungpinang','batam','bintan','karimun','natuna','lingga','anambas','inhil','bengkalis','peristiwa','raunwak','opini','advetorial','rilis','tokoh','hari ini sejarah','inspirasi','aok','bakti tni polri','ekonomi politik','pendidikan kesehatan','teknologi','pariwisata','hiburan','olahraga','internasional']
    mknbta_train = skd.load_files('F:/project/mknbta/static/data/train/', categories= categories, encoding= 'ISO-8859-1')
    mknbta_test = skd.load_files('F:/project/mknbta/static/data/test/', categories= categories, encoding= 'ISO-8859-1')

    mk_train_keys = mknbta_train.keys()
    mk_test_keys = mknbta_test.keys()
    mk_train_values = mknbta_train.values()
    mk_test_values = mknbta_test.values()
    mk_train_data = mknbta_train['data']
    mk_test_data = mknbta_test['data']
    mk_train_filenames = mknbta_train['filenames']
    mk_test_filenames = mknbta_test['filenames']
    mk_train_target_names = mknbta_train['target_names']
    mk_test_target_names = mknbta_test['target_names']
    mk_train_target = mknbta_train['target']
    mk_test_target = mknbta_test['target']
    mk_train_descr = mknbta_train['DESCR']
    mk_test_descr = mknbta_test['DESCR']

    #Step 1 word count train data
    count_vect = CountVectorizer()
    X_train_tf = count_vect.fit_transform(mknbta_train.data)
    mk_train_wc_shape = X_train_tf.shape

    #Step 2 TF IDF data train
    tfidf_transformer = TfidfTransformer()
    X_train_tfidf = tfidf_transformer.fit_transform(X_train_tf)
    mk_train_tfidf_shape = X_train_tfidf.shape

    #Naive Bayes Classifier
    clf = MultinomialNB().fit(X_train_tfidf, mknbta_train.target)

    #Step 3 word count and TF IDF data test
    X_test_tf = count_vect.transform(mknbta_test.data)
    mk_test_wc_shape = X_test_tf.shape
    X_test_tfidf = tfidf_transformer.transform(X_test_tf)
    mk_test_tfidf_shape = X_test_tfidf.shape

    predicted = clf.predict(X_test_tfidf)

    mk_accuracy = accuracy_score(mknbta_test.target, predicted)
    mk_metrics = metrics.classification_report(mknbta_test.target, predicted, target_names=mknbta_test.target_names)
    mk_mtrics_confusion = metrics.confusion_matrix(mknbta_test.target, predicted)

    context = {
        "mk_page_name" : "Klasifikasi",
        'cat' : categories,
        'mk_train' : mknbta_train,
        'mk_test' : mknbta_test,
        'mk_train_keys' : mk_train_keys,
        'mk_test_keys' : mk_test_keys,
        'mk_train_values' : mk_train_values,
        'mk_test_values' : mk_test_values,
        'mk_train_data' : mk_train_data,
        'mk_test_data' : mk_test_data,
        'mk_train_filenames' : mk_train_filenames,
        'mk_test_filenames' : mk_test_filenames,
        'mk_train_target_names' : mk_train_target_names,
        'mk_test_target_names' : mk_test_target_names,
        'mk_train_target' : mk_train_target,
        'mk_test_target' : mk_test_target,
        'mk_train_wc_shape' : mk_train_wc_shape,
        'mk_test_wc_shape' : mk_test_wc_shape,
        'mk_train_tfidf_shape' : mk_train_tfidf_shape,
        'mk_test_tfidf_shape' : mk_test_tfidf_shape,
        'mk_train_descr' : mk_train_descr,
        'mk_test_descr' : mk_test_descr,
        'predicted' : predicted,
        'mk_accuracy' : mk_accuracy,
        'mk_metrics' : mk_metrics,
        'mk_mtrics_confusion' : mk_mtrics_confusion,

    }
    return render(request, 'dashboard/classification.html', context)

@login_required(login_url='login')
def trainPage(request):
    s = StaticFilesStorage()
    f = list(get_files(s, location='data\\train'))
    context = {
        "mk_page_name" : "Data Train", 
        "flist" : f,
        }
    return render(request, 'train/index.html', context)