from django.db import models

# Create your models here.
class Category(models.Model):
    name = models.CharField(max_length=100, null=True)

    def __str__(self):
        return self.name

class Posts(models.Model):
    post = models.TextField()
    date_created = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.post

class GnbResult(models.Model):
    category = models.CharField(max_length=100)
    post = models.TextField()
    date_created = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.category

class MkTrain(models.Model):
    category = models.CharField(max_length=100)
    post = models.TextField()

    def __str__(self):
        return self.category

class MkTest(models.Model):
    category = models.CharField(max_length=100)
    post = models.TextField()

    def __str__(self):
        return self.category

class Report(models.Model):
    category = models.CharField(max_length=100)
    content = models.TextField()
    date_created = models.DateTimeField(auto_now_add=True)