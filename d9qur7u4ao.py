from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'sample_template.html', context)

# Alternative view example with additional logic
def another_view(request):
    """
    Another example of a Django view with more complex logic.
    """
    if request.method == 'POST':
        # Handle POST request
        data = request.POST.get('data', '')
        context = {'received_data': data, 'title': 'POST Response'}
    else:
        # Handle GET request
        context = {'title': 'Welcome', 'description': 'This is a sample page'}
    
    return render(request, 'another_template.html', context)