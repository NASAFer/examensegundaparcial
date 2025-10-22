// lib/models/usuario.dart

class Usuario {
  final String login;
  final String password;
  final String nombre;
  final String correo;

  Usuario({
    required this.login,
    required this.password,
    required this.nombre,
    required this.correo,
  });

  // Método opcional para facilitar la impresión
  @override
  String toString() {
    return 'Usuario(login: $login, nombre: $nombre, correo: $correo)';
  }
}
