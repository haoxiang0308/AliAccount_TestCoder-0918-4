class Puppet
  def initialize
    @users = {}
  end

  def create_user(username, password = nil, home_dir = nil)
    if @users.key?(username)
      puts "El usuario #{username} ya existe."
      return false
    end
    
    user_info = {
      username: username,
      password: password,
      home_dir: home_dir || "/home/#{username}",
      created_at: Time.now
    }
    
    @users[username] = user_info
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
    if @users.empty?
      puts "No hay usuarios registrados."
    else
      puts "Usuarios registrados:"
      @users.each do |username, info|
        puts "  - #{username} (Creado: #{info[:created_at]})"
      end
    end
  end

  def user_exists?(username)
    @users.key?(username)
  end

  def get_user_info(username)
    if @users.key?(username)
      @users[username]
    else
      nil
    end
  end
end

# Ejemplo de uso
if __FILE__ == $0
  puppet = Puppet.new
  
  # Crear algunos usuarios
  puppet.create_user("juan", "password123", "/home/juan")
  puppet.create_user("ana", "password456")
  puppet.create_user("pedro")
  
  # Listar usuarios
  puppet.list_users
  
  # Verificar si un usuario existe
  puts "¿Existe el usuario 'ana'? #{puppet.user_exists?('ana')}"
  
  # Obtener información de un usuario
  user_info = puppet.get_user_info("juan")
  puts "Información de juan: #{user_info}" if user_info
  
  # Eliminar un usuario
  puppet.delete_user("pedro")
  
  # Listar usuarios nuevamente
  puppet.list_users
end