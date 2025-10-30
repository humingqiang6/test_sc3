#!/usr/bin/env python3
"""
Script de demonstração para adicionar metadados a elementos XML
"""

from xml_metadata_adder import add_metadata_to_string, add_metadata_attributes_to_xml_file, generate_random_filename

def main():
    print("=== Demonstração: Adição de Metadados a Elementos XML ===\n")
    
    # Exemplo 1: Processar XML como string
    print("1. Processando XML como string:")
    sample_xml = """<?xml version="1.0" encoding="UTF-8"?>
<library>
    <book genre="fiction">
        <title>O Senhor dos Anéis</title>
        <author>J.R.R. Tolkien</author>
        <year>1954</year>
    </book>
</library>"""
    
    print("XML original:")
    print(sample_xml)
    
    result_xml = add_metadata_to_string(sample_xml)
    print("\nXML com metadados:")
    print(result_xml)
    
    # Salvar em arquivo com nome aleatório
    output_filename = generate_random_filename()
    with open(f"/workspace/{output_filename}", 'w', encoding='utf-8') as f:
        f.write(result_xml)
    print(f"\nXML com metadados salvo em: {output_filename}")
    
    print("\n" + "="*60 + "\n")
    
    # Exemplo 2: Processar arquivo XML existente
    print("2. Processando arquivo XML existente (sample_data.xml):")
    
    output_file = add_metadata_attributes_to_xml_file('/workspace/sample_data.xml')
    print(f"Arquivo com metadados salvo em: {output_file}")

if __name__ == "__main__":
    main()