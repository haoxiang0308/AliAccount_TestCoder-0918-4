from django.shortcuts import render
from django.http import HttpResponse


def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!'
    }
    return render(request, 'sample_template.html', context)


def another_view(request):
    """
    Another sample view demonstrating different functionality.
    """
    context = {
        'page_title': 'Another Page',
        'content': 'This is another view in our Django app.'
    }
    return render(request, 'another_template.html', context)