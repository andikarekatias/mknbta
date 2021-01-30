import django_filters
from .models import *

class CatFilter(django_filters.FilterSet):
    class Meta:
        model = Category
        fields = ['name']
    
    def __init__(self, *args, **kwargs):
        super(CatFilter, self).__init__(*args, **kwargs)
        self.filters['name'].label=""
        self.filters['name'].field.widget.attrs.update({'class': 'w3-input w3-border w3-half'})