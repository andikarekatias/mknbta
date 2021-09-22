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
from django.templatetags.static import static
from django.contrib.staticfiles.storage import StaticFilesStorage
from django.contrib.staticfiles.utils import get_files
from pandas.io.formats.format import Datetime64Formatter


from .forms import UserForm
from .models import Category, Report
from .decorators import unauthenticated_user, allowed_users

from dashboard.classification import core



# Create your views here.
User = get_user_model()

@login_required(login_url='login')
def index(request):
    users = User.objects.all()
    category = Category.objects.all()
    report = Report.objects.all()

    total_users = users.count()
    total_cat = category.count()

    context = {
        'users' : users,
        'category' : category,
        "mk_page_name" : "Dashboard",
        'total_users' : total_users,
        'total_cat' : total_cat,
        "new_count_news_data" : core.new_count_news_data,
        "rep_cf" : core.report_cf(),
        "rep_acc" : core.report_acc(),
        "rep_recall" : core.report_rcs(),
        "report" : report,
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
    if request.method == 'POST':
        text = request.POST['input_text']
        hasil = core.classification(text)
        context = {
            "mk_page_name" : "Klasifikasi",
            'hasil' : hasil
            }
        return render(request, 'dashboard/classification.html', context)
    context = {
            "mk_page_name" : "Klasifikasi",
    }
    return render(request, 'dashboard/classification.html', context)

@login_required(login_url='login')
def reportPage(request):
    report = Report.objects.all()
    context = {
        "mk_page_name" : "Report",
        "news_data" : core.news_data,
        "new_count_news_data" : core.new_count_news_data,
        "new_sentences" : core.new_sentences,
        "X_train_counts" : core.X_train_counts,
        "X_train_tfidf" : core.X_train_tfidf,
        "rep_cf" : core.report_cf(),
        "rep_acc" : core.report_acc(),
        "rep_cls" : core.report_classification(),
        "tfidf" : core.print_tfidf,
        "training" : core.result_nb,
        "report" : report,
    }
    return render(request, 'dashboard/report.html', context)

@login_required(login_url='login')
def deleteReport(request, pk):
    report = Report.objects.get(id=pk)
    if request.method == 'POST':
        report.delete()
        return redirect('/dashboard/report')

    context = {
        'report' : report,
        "mk_page_name" : "Hapus Report", 
        }
    return render(request, 'dashboard/dreport.html', context)

    