from django.shortcuts import render
from django.http import HttpResponse


def sample_template_view(request):
    """
    A Django view that renders a template with context data.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Renders the template 'sample_template.html' with the context
    return render(request, 'sample_template.html', context)


def another_template_view(request):
    """
    Another example of a Django view that renders a template.
    """
    context = {
        'page_title': 'Another Page',
        'content': 'This is another example of a Django template view.',
        'user_count': 125
    }
    
    return render(request, 'another_template.html', context)