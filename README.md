# Adição de Metadados a Elementos XML

Este projeto contém scripts Python para adicionar atributos de metadados a elementos XML e salvar o resultado em arquivos com nomes aleatórios.

## Arquivos

- `xml_metadata_adder.py`: Script principal com funcionalidades completas
- `add_xml_metadata.py`: Script de demonstração inicial
- `sample_data.xml`: Arquivo XML de exemplo

## Funcionalidades

O script adiciona automaticamente os seguintes atributos de metadados a cada elemento XML:

- `id`: ID único gerado aleatoriamente para cada elemento
- `modified`: Timestamp do momento da modificação
- `version`: Versão do elemento (1.0)
- `source`: Origem do elemento (auto-generated)
- `type`: Tipo do elemento (nome da tag)

## Como Usar

### Para processar uma string XML diretamente:

```python
from xml_metadata_adder import add_metadata_to_string

xml_original = """<root><element>Conteúdo</element></root>"""
xml_com_metadados = add_metadata_to_string(xml_original)
print(xml_com_metadados)
```

### Para processar um arquivo XML:

```python
from xml_metadata_adder import add_metadata_attributes_to_xml_file

# Processa um arquivo XML e salva com nome aleatório
arquivo_saida = add_metadata_attributes_to_xml_file('caminho/para/arquivo_entrada.xml')
print(f'Arquivo com metadados salvo em: {arquivo_saida}')

# Ou especifica um nome de saída
arquivo_saida = add_metadata_attributes_to_xml_file('entrada.xml', 'saida.xml')
```

## Exemplo de Saída

Antes:
```xml
<book id="1">
    <title>Python Programming</title>
    <author>John Doe</author>
</book>
```

Depois:
```xml
<book id="1" modified="2025-10-30T18:07:04.386038" version="1.0" 
      source="auto-generated" type="book">
    <title id="3213jdhp" modified="2025-10-30T18:07:04.386047" 
           version="1.0" source="auto-generated" type="title">
      Python Programming
    </title>
    <author id="agkuhzcs" modified="2025-10-30T18:07:04.386053" 
           version="1.0" source="auto-generated" type="author">
      John Doe
    </author>
</book>
```