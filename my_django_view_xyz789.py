from django.shortcuts import render
from django.http import HttpResponse

def home_view(request):
    """
    A Django view that renders a home page template
    """
    context = {
        'title': 'Home Page',
        'welcome_message': 'Welcome to our Django application!',
        'features': [
            'Feature 1: User authentication',
            'Feature 2: Data management',
            'Feature 3: Responsive design'
        ]
    }
    
    # Render the home template with context
    return render(request, 'home.html', context)

def about_view(request):
    """
    A Django view that renders an about page template
    """
    context = {
        'page_title': 'About Us',
        'about_content': 'Learn more about our company and mission'
    }
    
    return render(request, 'about.html', context)