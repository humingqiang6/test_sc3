# Ansible Playbook: Variables to Random File

This playbook demonstrates how to define variables in Ansible and save them to a file with a randomly generated name.

## Files in this project:

- `playbook.yml`: The main Ansible playbook that defines variables and saves them to a file with a random name
- `inventory`: The inventory file that defines the target host
- `README.md`: This documentation file

## How it works:

1. The playbook defines several variables of different types (string, integer, list, dictionary)
2. It generates a random filename using a combination of a random number and timestamp
3. It saves the variables to a file in `/tmp/` directory with the random name
4. It displays the name of the generated file

## Running the playbook:

```bash
ansible-playbook -i inventory playbook.yml
```

The playbook will create a file with a name similar to `/tmp/ansible_vars_271_1761808953.txt` containing the defined variables.