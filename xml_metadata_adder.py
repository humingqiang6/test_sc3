import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime
import os


def add_metadata_attributes_to_xml_file(input_file_path, output_file_path=None):
    """
    Lê um arquivo XML, adiciona atributos de metadados a todos os elementos e salva em um novo arquivo.
    
    Args:
        input_file_path (str): Caminho para o arquivo XML de entrada
        output_file_path (str, optional): Caminho para o arquivo de saída. Se None, gera nome aleatório.
    
    Returns:
        str: Caminho do arquivo de saída
    """
    # Lê o conteúdo do arquivo XML
    with open(input_file_path, 'r', encoding='utf-8') as file:
        xml_content = file.read()
    
    # Adiciona os atributos de metadados
    root = add_metadata_attributes(xml_content)
    
    # Define o nome do arquivo de saída
    if output_file_path is None:
        output_file_path = os.path.join(os.path.dirname(input_file_path), generate_random_filename())
    
    # Salva o XML modificado
    tree = ET.ElementTree(root)
    tree.write(output_file_path, encoding='utf-8', xml_declaration=True)
    
    return output_file_path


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
        
        # Adiciona um atributo de tipo baseado no nome da tag
        element.set('type', element.tag)
    
    return root


def generate_random_filename(extension='xml'):
    """
    Gera um nome de arquivo aleatório
    """
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
    return f"metadata_{timestamp}_{random_part}.{extension}"


def add_metadata_to_string(xml_string):
    """
    Adiciona atributos de metadados a uma string XML e retorna a string resultante
    
    Args:
        xml_string (str): String contendo XML
        
    Returns:
        str: String XML com atributos de metadados adicionados
    """
    root = add_metadata_attributes(xml_string)
    ET.indent(root, space="  ", level=0)
    return ET.tostring(root, encoding='unicode')


def main():
    """
    Função principal para demonstração
    """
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
    result_xml = add_metadata_to_string(sample_xml)
    
    print("XML com atributos de metadados:")
    print(result_xml)
    
    # Salva em arquivo com nome aleatório
    filename = generate_random_filename()
    with open(f"/workspace/{filename}", 'w', encoding='utf-8') as f:
        f.write(result_xml)
    
    print(f"\nXML com metadados também foi salvo em: {filename}")


if __name__ == "__main__":
    main()