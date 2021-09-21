from django.urls import path
from . import views

urlpatterns = [
    path('',views.index, name = 'index'),
    path('register/', views.register, name= 'register'),
    path('edit_user/<str:pk>/', views.updateUser, name= 'edit_user'),
    path('delete_user/<str:pk>/', views.deleteUser, name= 'delete_user'),
    path('user/', views.userPage, name='user'),
    path('login/', views.loginPage, name= 'login'),
    path('logout/', views.logoutUser, name='logout'),
    path('classification/', views.classificationPage, name='classification'),
    path('report/', views.reportPage, name='report'),
    path('delete_report/<str:pk>/', views.deleteReport, name= 'delete_report'),
]