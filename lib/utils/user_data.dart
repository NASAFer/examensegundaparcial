// lib/utils/user_data.dart
import '../models/usuario.dart';

// Lista de usuarios inicial y que se actualizará en tiempo de ejecución
List<Usuario> listaUsuarios = [
  Usuario(
    login: 'user1',
    password: 'pass1',
    nombre: 'Juan Pérez',
    correo: 'juan.perez@example.com',
  ),
  Usuario(
    login: 'admin',
    password: 'password123',
    nombre: 'Administrador Principal',
    correo: 'admin@example.com',
  ),
];

/// Busca un usuario por login y password.
/// Retorna el objeto Usuario si lo encuentra, o null si no.
Usuario? validarCredenciales(String login, String password) {
  try {
    return listaUsuarios.firstWhere(
      (user) => user.login == login && user.password == password,
    );
  } catch (e) {
    // Retorna null si no se encuentra el usuario
    return null;
  }
}

/// Agrega un nuevo usuario a la lista local.
void registrarUsuario(Usuario nuevoUsuario) {
  listaUsuarios.add(nuevoUsuario);
  print('Usuario registrado: ${nuevoUsuario.nombre}');
  print('Total de usuarios: ${listaUsuarios.length}');
}
