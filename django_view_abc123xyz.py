from django.shortcuts import render
from django.http import HttpResponse


def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Welcome to My Site',
        'message': 'This is a sample view rendering a template.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)


def another_view(request):
    """
    Another example view that could be part of the same app.
    """
    return HttpResponse("This is a simple response view.")