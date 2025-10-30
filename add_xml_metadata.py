import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime


def add_metadata_attributes(xml_string):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parse do XML original
    root = ET.fromstring(xml_string)
    
    # Adiciona atributos de metadados a cada elemento
    for element in root.iter():
        # Adiciona ID único se não existir
        if 'id' not in element.attrib:
            unique_id = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
            element.set('id', unique_id)
        
        # Adiciona timestamp de modificação
        element.set('modified', datetime.now().isoformat())
        
        # Adiciona versão do elemento
        element.set('version', '1.0')
        
        # Adiciona atributo de origem
        element.set('source', 'auto-generated')
    
    return root


def generate_random_filename(extension='xml'):
    """
    Gera um nome de arquivo aleatório
    """
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
    return f"metadata_{timestamp}_{random_part}.{extension}"


def main():
    # Exemplo de XML de entrada
    sample_xml = """<?xml version="1.0" encoding="UTF-8"?>
<document>
    <header>
        <title>Exemplo de Documento</title>
        <author>José Silva</author>
    </header>
    <content>
        <section id="intro">
            <paragraph>Este é um exemplo de conteúdo.</paragraph>
            <paragraph>Outro parágrafo de exemplo.</paragraph>
        </section>
        <section id="conclusion">
            <paragraph>Conclusão do documento.</paragraph>
        </section>
    </content>
</document>"""
    
    print("XML original:")
    print(sample_xml)
    print("\n" + "="*50 + "\n")
    
    # Adiciona atributos de metadados
    modified_root = add_metadata_attributes(sample_xml)
    
    # Gera nome de arquivo aleatório
    filename = generate_random_filename()
    
    # Salva em arquivo
    tree = ET.ElementTree(modified_root)
    tree.write(f"/workspace/{filename}", encoding='utf-8', xml_declaration=True)
    
    print(f"XML com metadados salvos em: {filename}")
    
    # Mostra o XML resultante
    ET.indent(modified_root, space="  ", level=0)  # Formata para melhor leitura
    result_xml = ET.tostring(modified_root, encoding='unicode')
    print("\nXML com atributos de metadados:")
    print(result_xml)


if __name__ == "__main__":
    main()