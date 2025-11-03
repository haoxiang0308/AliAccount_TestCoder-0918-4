
class Puppet:
    def __init__(self):
        self.users = {}

    def create_user(self, username, password=None, home_dir=None):
        if username in self.users:
            print(f"El usuario {username} ya existe.")
            return False
        
        user_info = {
            'username': username,
            'password': password,
            'home_dir': home_dir or f"/home/{username}",
            'created_at': __import__('datetime').datetime.now()
        }
        
        self.users[username] = user_info
        print(f"Usuario {username} creado exitosamente.")
        return True

    def delete_user(self, username):
        if username in self.users:
            del self.users[username]
            print(f"Usuario {username} eliminado exitosamente.")
            return True
        else:
            print(f"El usuario {username} no existe.")
            return False

    def list_users(self):
        if not self.users:
            print("No hay usuarios registrados.")
        else:
            print("Usuarios registrados:")
            for username, info in self.users.items():
                print(f"  - {username} (Creado: {info['created_at']})")

    def user_exists(self, username):
        return username in self.users

    def get_user_info(self, username):
        return self.users.get(username)

# Ejemplo de uso
if __name__ == '__main__':
    puppet = Puppet()
    
    # Crear algunos usuarios
    puppet.create_user('juan', 'password123', '/home/juan')
    puppet.create_user('ana', 'password456')
    puppet.create_user('pedro')
    
    # Listar usuarios
    puppet.list_users
    
    # Verificar si un usuario existe
    print(f"¿Existe el usuario 'ana'? {puppet.user_exists('ana')}")
    
    # Obtener información de un usuario
    user_info = puppet.get_user_info('juan')
    print(f"Información de juan: {user_info}")
    
    # Eliminar un usuario
    puppet.delete_user('pedro')
    
    # Listar usuarios nuevamente
    puppet.list_users
