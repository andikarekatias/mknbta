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


from .forms import UserForm, CategoryForm, PostForm, TrainForm, TestForm
from .models import Category, Posts, GnbResult, MkTest, MkTrain
from .filters import CatFilter
from .decorators import unauthenticated_user, allowed_users

from sklearn.naive_bayes import MultinomialNB
from sklearn.feature_extraction.text import CountVectorizer
from sklearn.feature_extraction.text import TfidfTransformer


# Create your views here.
User = get_user_model()

@login_required(login_url='login')
def gnbClassification(request):
    #Load data
    categories = Category.objects.all()
    mknbta_train = MkTrain.objects.values('category','post')
    mknbta_test = MkTest.objects.all()
    mk_train_keys = mknbta_train.first().keys()
    #mknbta_train_str = str(mknbta_train)
    #mknbta_test_str = str(mknbta_train)

    #word count
    count_vect = CountVectorizer(encoding = 'ISO-8859-1',lowercase = False)
    mknbta_train = str(mknbta_train)
    mknbta_train = [mknbta_train]
    X_train_tf = count_vect.fit_transform(mknbta_train)
    mk_tf_shape = X_train_tf.shape

    # #TF IDF
    # tfidf_transformer = TfidfTransformer()
    # X_train_tfidf = tfidf_transformer.fit_transform(X_train_tf)
    # mk_tfidf_shape = X_train_tfidf.shape

    #Naive Bayes Classifier
    # clf = MultinomialNB().fit(X_train_tfidf, mknbta_train.category

    # text_new = ['jembatan barelang adalah ikon kota batam', 'kepanjangan barelang adalah batam rempang galang']
    # X_new_counts = count_vect.transform(text_new)
    # X_new_tfidf = tfidf_transformer.transform(X_new_counts)
    # predicted = clf.predict(X_new_tfidf)


    context = {
        "mk_page_name" : "Klasifikasi",
        'cat' : categories,
        'mk_train' : mknbta_train,
        'mk_test' : mknbta_test,
        'mk_tf_shape' : mk_tf_shape,
        # 'mk_tfidf_shape' : mk_tfidf_shape,
        'mk_train_keys' : mk_train_keys,
        # 'predicted' : predicted,

    }
    return render(request, 'dashboard/gnbc.html', context)

@login_required(login_url='login')
def postsPage(request):
    posts = Posts.objects.all()
    context = {
        'posts' : posts,
        "mk_page_name" : "Posts"
    }
    return render(request, 'post/index.html', context)

@login_required(login_url='login')
def post(request, pk):
    post = Posts.objects.get(id=pk)
    context = {
        'post' : post,
        "mk_page_name" : "Posts"
    }
    return render(request, 'post/post.html', context)

@login_required(login_url='login')
def addPost(request):
    form = PostForm()
    if request.method == 'POST':
        form = PostForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, 'Pos Berhasil di tambahkan')
            return redirect('/dashboard/posts/')
    context = {
        'form' : form,
        "mk_page_name" : "Tambah Pos"
    }
    return render(request, 'post/add_post.html', context)

@login_required(login_url='login')
def deletePost(request, pk):
    posts = Posts.objects.get(id=pk)
    if request.method == 'POST':
        posts.delete()
        return redirect('/dashboard/posts/')

    context = {
        "post" : posts,
        "mk_page_name" : "Hapus Pos", 
        }
    return render(request, 'post/delete.html', context)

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

@login_required(login_url='login')
def categoryPage(request):
    category = Category.objects.all()
    form = CategoryForm()
    if request.method == 'POST':
        form = CategoryForm(request.POST) 
        if form.is_valid():
            form.save()
            cat = form.cleaned_data.get('name')
            messages.success(request, 'Kategori ' + cat + ' Berhasil di tambahkan')
            return redirect('/dashboard/category/')
    else :
        form = CategoryForm()

    catFilter = CatFilter(request.GET, queryset=category)
    category = catFilter.qs

    context = {
        "category" : category,
        'form' : form,
        "mk_page_name" : "Kategori",
        'catFilter' : catFilter
        }
    return render(request, 'category/index.html', context)

@login_required(login_url='login')
def updateCat(request, pk):
    category = Category.objects.get(id=pk)
    catName = category.name
    form = CategoryForm(instance=category)
    if request.method == 'POST':
        form = CategoryForm(request.POST, instance=category)
        if form.is_valid():
            form.save()
            cat = form.cleaned_data.get('name')
            messages.success(request, 'Kategori ' + catName + ' Berhasil di ubah menjadi ' + cat)
            return redirect('/dashboard/category/')

    context = {
        'form' : form,
        "mk_page_name" : "Edit Kategori" 
        }
    return render(request, 'category/cat_form.html', context)

@login_required(login_url='login')
def deleteCat(request, pk):
    category = Category.objects.get(id=pk)
    if request.method == 'POST':
        category.delete()
        return redirect('/dashboard/category/')

    context = {
        'name' : category,
        "mk_page_name" : "Hapus Kategori", 
        }
    return render(request, 'category/delete.html', context)

def mk404Page(request, exception):
    context = {
        "mk_page_name" : "404", 
        }
    return render(request, 'inc/404.html', context)

@login_required(login_url='login')
def trainPage(request):
    mknbta_train = MkTrain.objects.all()
    if request.method == 'POST':
        form = TrainForm(request.POST) 
        if form.is_valid():
            form.save()
            messages.success(request, 'Data berhasil di tambahkan')
            return redirect('/dashboard/data_train/')
    else :
        form = TrainForm()

    context = {
        "mk_page_name" : "Train Data",
        'form' : form,
        'mk_train' : mknbta_train,
    }
    return render(request, 'train/index.html', context)

@login_required(login_url='login')
def updateTrain(request, pk):
    mknbta_train = MkTrain.objects.get(id=pk)
    form = TrainForm(instance=mknbta_train)
    if request.method == 'POST':
        form = TrainForm(request.POST, instance=mknbta_train)
        if form.is_valid():
            form.save()
            messages.success(request, 'Data  Berhasil di update ')
            return redirect('/dashboard/data_train/')

    context = {
        'form' : form,
        "mk_page_name" : "Edit Data Train" 
        }
    return render(request, 'train/train_form.html', context)

@login_required(login_url='login')
def deleteTrain(request, pk):
    mknbta_train = MkTrain.objects.get(id=pk)
    if request.method == 'POST':
        mknbta_train.delete()
        return redirect('/dashboard/data_train/')

    context = {
        'mk_train' : mknbta_train,
        "mk_page_name" : "Hapus Data Train", 
        }
    return render(request, 'train/delete.html', context)

@login_required(login_url='login')
def testPage(request):
    mknbta_test = MkTest.objects.all()
    if request.method == 'POST':
        form = TrainForm(request.POST) 
        if form.is_valid():
            form.save()
            messages.success(request, 'Data berhasil di tambahkan')
            return redirect('/dashboard/data_train/')
    else :
        form = TrainForm()

    context = {
        "mk_page_name" : "Test Data",
        'form' : form,
        'mk_test' : mknbta_test,
    }
    return render(request, 'test/index.html', context)

@login_required(login_url='login')
def updateTest(request, pk):
    mknbta_test = MkTest.objects.get(id=pk)
    form = TestForm(instance=mknbta_test)
    if request.method == 'POST':
        form = TestForm(request.POST, instance=mknbta_test)
        if form.is_valid():
            form.save()
            messages.success(request, 'Data  Berhasil di update ')
            return redirect('/dashboard/data_test/')

    context = {
        'form' : form,
        "mk_page_name" : "Edit Data Test" 
        }
    return render(request, 'test/test_form.html', context)

@login_required(login_url='login')
def deleteTest(request, pk):
    mknbta_test = MkTest.objects.get(id=pk)
    if request.method == 'POST':
        mknbta_test.delete()
        return redirect('/dashboard/data_test/')

    context = {
        'mk_test' : mknbta_test,
        "mk_page_name" : "Hapus Data Test", 
        }
    return render(request, 'test/delete.html', context)