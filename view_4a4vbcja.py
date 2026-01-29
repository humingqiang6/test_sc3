from django.shortcuts import render


def my_view(request):
    """A Django view that renders a template."""
    context = {
        'message': 'Hello, World!',
        'items': ['Item 1', 'Item 2', 'Item 3'],
    }
    return render(request, 'my_template.html', context)
