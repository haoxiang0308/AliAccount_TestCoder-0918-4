from django.shortcuts import render


def example_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'message': 'Hello, World!',
    }
    return render(request, 'example_template.html', context)
