#!/usr/bin/env python3
"""
Demonstração de como usar um template para gerar arquivos de configuração
com nome aleatório, como seria feito no Chef.
"""
import os
import random
import string
from datetime import datetime

def generate_random_filename(extension="conf"):
    """Gera um nome de arquivo aleatório."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
    return f"config_{random_string}.{extension}"

def render_template(template_content, **variables):
    """Renderiza um template substituindo variáveis."""
    content = template_content
    for key, value in variables.items():
        placeholder = f"<%= @{key} %>"
        content = content.replace(placeholder, str(value))
    
    # Substitui o placeholder de data/hora
    content = content.replace(
        '<%= Time.now.strftime(\'%Y-%m-%d %H:%M:%S\') %>', 
        datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    )
    
    return content

# Conteúdo do template (equivalente ao arquivo .erb do Chef)
template_content = """# Arquivo de configuração gerado por template Chef
# Criado em <%= Time.now.strftime('%Y-%m-%d %H:%M:%S') %>

[database]
host = <%= @database_host %>
port = <%= @database_port %>
name = <%= @database_name %>

[server]
port = <%= @server_port %>
debug = <%= @debug_mode %>

[app]
name = <%= @app_name %>
version = <%= @version %>
"""

# Variáveis que seriam passadas para o template (equivalente às variáveis no cookbook Chef)
template_variables = {
    'database_host': 'localhost',
    'database_port': 5432,
    'database_name': 'myapp',
    'server_port': 8080,
    'debug_mode': True,
    'app_name': 'Chef Config Example',
    'version': '1.0.0'
}

# Renderiza o template com as variáveis
rendered_content = render_template(template_content, **template_variables)

# Gera um nome aleatório para o arquivo de configuração
random_filename = generate_random_filename("conf")

# Caminho completo do arquivo
output_path = f"/tmp/{random_filename}"

# Escreve o conteúdo gerado no arquivo
with open(output_path, 'w') as f:
    f.write(rendered_content)

print("Arquivo de configuração gerado com sucesso!")
print(f"Nome do arquivo: {output_path}")
print("\nConteúdo do arquivo:")
print("=" * 50)
print(rendered_content)
print("=" * 50)

# Mostra também onde está o template original
print(f"\nTemplate original está em: /workspace/chef_config_example/templates/config.erb")
print(f"Receita Chef está em: /workspace/chef_config_example/recipes/default.rb")