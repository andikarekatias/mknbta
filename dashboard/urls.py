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
    path('category/', views.categoryPage, name='category'),
    path('edit_cat/<str:pk>/', views.updateCat, name='edit_cat'),
    path('delete_cat/<str:pk>/', views.deleteCat, name='delete_cat'),
    path('klasifikasi/', views.gnbClassification, name='klasifikasi'),
    path('data_train/', views.trainPage, name='data_train'),
    path('edit_train/<str:pk>/', views.updateTrain, name='edit_train'),
    path('delete_train/<str:pk>/', views.deleteTrain, name='delete_train'),
    path('data_test/', views.testPage, name='data_test'),
    path('edit_test/<str:pk>/', views.updateTest, name='edit_test'),
    path('delete_test/<str:pk>/', views.deleteTest, name='delete_test')
]