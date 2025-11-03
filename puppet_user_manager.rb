class Puppet
  def initialize
    @users = {}
  end

  def create_user(username, password = nil, options = {})
    if @users.key?(username)
      puts "El usuario #{username} ya existe."
      return false
    end

    user_data = {
      username: username,
      password: password,
      home_dir: options[:home_dir] || "/home/#{username}",
      shell: options[:shell] || "/bin/bash",
      groups: options[:groups] || []
    }

    @users[username] = user_data
    puts "Usuario #{username} creado exitosamente."
    true
  end

  def delete_user(username)
    if @users.key?(username)
      @users.delete(username)
      puts "Usuario #{username} eliminado exitosamente."
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end

  def list_users
    puts "Usuarios gestionados por Puppet:"
    @users.each do |username, data|
      puts "  - #{username} (Home: #{data[:home_dir]}, Shell: #{data[:shell]})"
    end
  end

  def find_user(username)
    if @users.key?(username)
      @users[username]
    else
      nil
    end
  end

  def add_user_to_group(username, group)
    if @users.key?(username)
      unless @users[username][:groups].include?(group)
        @users[username][:groups] << group
        puts "Usuario #{username} agregado al grupo #{group}."
      else
        puts "Usuario #{username} ya pertenece al grupo #{group}."
      end
      true
    else
      puts "El usuario #{username} no existe."
      false
    end
  end
end

# Ejemplo de uso
if __FILE__ == $0
  puppet = Puppet.new
  
  # Crear algunos usuarios
  puppet.create_user("juan", "password123", home_dir: "/home/juan", shell: "/bin/bash", groups: ["sudo"])
  puppet.create_user("ana", "password456", home_dir: "/home/ana", shell: "/bin/zsh")
  puppet.create_user("pedro", nil, home_dir: "/home/pedro", groups: ["developers", "users"])
  
  # Listar usuarios
  puppet.list_users
  
  # Agregar usuario a grupo
  puppet.add_user_to_group("ana", "developers")
  
  # Buscar usuario específico
  user_data = puppet.find_user("juan")
  puts "Información de juan: #{user_data}" if user_data
  
  # Eliminar usuario
  puppet.delete_user("pedro")
  
  # Listar usuarios nuevamente
  puppet.list_users
end