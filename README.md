# Playbooks de Ansible para Definir y Guardar Variables

Este repositorio contiene dos ejemplos de playbooks de Ansible que definen variables y las guardan en archivos con nombres aleatorios.

## Archivos incluidos

1. `playbook_guardar_variables.yml` - Guarda variables en formato de texto
2. `playbook_guardar_variables_json.yml` - Guarda variables en formato JSON

## Cómo ejecutar los playbooks

### Requisitos
- Ansible instalado

### Ejecutar el primer playbook (formato de texto)
```bash
ansible-playbook playbook_guardar_variables.yml
```

### Ejecutar el segundo playbook (formato JSON)
```bash
ansible-playbook playbook_guardar_variables_json.yml
```

## Descripción

Ambos playbooks:
1. Definen variables en la sección `vars`
2. Generan un nombre de archivo aleatorio usando el filtro `random` de Ansible
3. Guardan las variables en un archivo con el nombre generado
4. Verifican que el archivo fue creado correctamente

El primer playbook guarda las variables en formato de texto plano, mientras que el segundo las guarda en formato JSON para un uso más estructurado.

Los archivos se guardan en `/tmp/` con nombres como:
- `/tmp/ansible_vars_12345.txt`
- `/tmp/ansible_vars_123456.json`