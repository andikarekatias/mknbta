from django.contrib.auth.forms import UserCreationForm
from django.contrib.auth import get_user_model
from django import forms
from django.forms import ModelForm
from .models import Category, Posts, MkTrain, MkTest
User = get_user_model()

class UserForm(UserCreationForm):
    class Meta:
        model = User
        fields = ['username', 'email', 'first_name', 'last_name', 'password1', 'password2']

    def __init__(self, *args, **kwargs):
        super(UserForm, self).__init__(*args, **kwargs)
        for visible in self.visible_fields():
            visible.field.widget.attrs['class'] = 'w3-input w3-border'
            visible.field.widget.attrs['placeholder'] = visible.field.label

class CategoryForm(ModelForm):
    class Meta:
        model = Category
        fields = ['name']
    
    def __init__(self, *args, **kwargs):
        super(CategoryForm, self).__init__(*args, **kwargs)
        for visible in self.visible_fields():
            visible.field.widget.attrs['class'] = 'w3-input w3-border'
            visible.field.widget.attrs['placeholder'] = visible.field.label

class PostForm(ModelForm):
    class Meta:
        model = Posts
        fields = ['post']

    def __init__(self, *args, **kwargs):
        super(PostForm, self).__init__(*args, **kwargs)
        for visible in self.visible_fields():
            visible.field.widget.attrs['class'] = 'w3-input w3-border-0 w3-round-xxlarge'
            visible.field.widget.attrs['placeholder'] = visible.field.label

class TrainForm(ModelForm):
    class Meta:
        model = MkTrain
        fields = ['category', 'post']
    
    def __init__(self, *args, **kwargs):
        super(TrainForm, self).__init__(*args, **kwargs)
        for visible in self.visible_fields():
            visible.field.widget.attrs['class'] = 'w3-input w3-border-0 w3-round-xxlarge'
            visible.field.widget.attrs['placeholder'] = visible.field.label

class TestForm(ModelForm):
    class Meta:
        model = MkTest
        fields = ['category', 'post']
    
    def __init__(self, *args, **kwargs):
        super(TestForm, self).__init__(*args, **kwargs)
        for visible in self.visible_fields():
            visible.field.widget.attrs['class'] = 'w3-input w3-border-0 w3-round-xxlarge'
            visible.field.widget.attrs['placeholder'] = visible.field.label