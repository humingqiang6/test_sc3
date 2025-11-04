# Recurso Chef para gestionar archivos
file '/tmp/ejemplo.txt' do
  content 'Este es un archivo de ejemplo gestionado por Chef'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Otro ejemplo con un archivo diferente
file '/tmp/configuracion.conf' do
  content <<~EOH
    # Archivo de configuración
    parametro1=valor1
    parametro2=valor2
  EOH
  owner 'root'
  group 'root'
  mode '0644'
  action [:create, :touch]
end

# Ejemplo de eliminación de un archivo
file '/tmp/archivo_a_eliminar.txt' do
  action :delete
end