import os
import uuid
from django.shortcuts import render
from django.conf import settings


def render_template_to_file(request):
    """
    A Django view that renders a template and saves the rendered content
    to a randomly named .py file.
    """
    # Context data to pass to the template
    context = {
        'title': 'Rendered Template',
        'message': 'This template was rendered and saved to a file.',
        'data': ['item1', 'item2', 'item3'],
    }
    
    # Render the template with the context
    rendered_content = render(request, 'my_template.html', context).content.decode('utf-8')
    
    # Generate a random filename using UUID
    random_filename = f"{uuid.uuid4().hex}.py"
    
    # Define the output directory (you can change this to your preferred location)
    output_dir = os.path.join(settings.BASE_DIR, 'rendered_templates')
    
    # Create the directory if it doesn't exist
    os.makedirs(output_dir, exist_ok=True)
    
    # Full path to the output file
    output_path = os.path.join(output_dir, random_filename)
    
    # Write the rendered content to the file
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write(rendered_content)
    
    # Return a response indicating success
    return render(request, 'success.html', {
        'filename': random_filename,
        'filepath': output_path,
    })
