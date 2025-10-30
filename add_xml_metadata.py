import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime

def add_metadata_attributes(xml_content):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Adiciona atributos de metadados a todos os elementos
    for element in root.iter():
        # Adiciona um ID único
        element.set('id', ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)))
        
        # Adiciona timestamp
        element.set('timestamp', datetime.now().isoformat())
        
        # Adiciona versão de metadados
        element.set('metadata_version', '1.0')
        
        # Adiciona fonte
        element.set('source', 'auto-generated')
    
    return root

def generate_random_filename(extension='xml'):
    """
    Gera um nome de arquivo aleatório
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    return f"{random_string}.{extension}"

def main():
    # XML de exemplo
    xml_example = """<?xml version="1.0" encoding="UTF-8"?>
<root>
    <person>
        <name>John Doe</name>
        <age>30</age>
        <city>New York</city>
    </person>
    <person>
        <name>Jane Smith</name>
        <age>25</age>
        <city>Los Angeles</city>
    </person>
</root>"""
    
    # Adiciona metadados
    root_with_metadata = add_metadata_attributes(xml_example)
    
    # Gera nome de arquivo aleatório
    filename = generate_random_filename('xml')
    
    # Salva em arquivo
    tree = ET.ElementTree(root_with_metadata)
    tree.write(filename, encoding='utf-8', xml_declaration=True)
    
    print(f"XML com metadados salvo em: {filename}")
    
    # Mostra o XML resultante
    ET.dump(root_with_metadata)

if __name__ == "__main__":
    main()