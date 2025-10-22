// lib/screens/bienvenida_screen.dart
import 'package:flutter/material.dart';
import '../models/usuario.dart';
import 'login_screen.dart';

class BienvenidaScreen extends StatelessWidget {
  final Usuario usuario;
  const BienvenidaScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    // Estilo de la interfaz similar a la imagen
    final Color primaryColor = Colors.deepPurple;
    final Color accentColor = Colors.redAccent;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Bienvenido'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: primaryColor,
        automaticallyImplyLeading: false, // Oculta el botón de regreso
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  // Ícono de usuario
                  Icon(Icons.person, size: 80, color: primaryColor),
                  const SizedBox(height: 30),
                  // Nombre del usuario (Interfaz de bienvenid@ funcionando)
                  Text(
                    usuario.nombre,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Login
                  Text(
                    'Login: ${usuario.login}',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  // Correo
                  Text(
                    'Correo: ${usuario.correo}',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 40),
                  // Botón de Cerrar Sesión
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Regresar a la pantalla de Login y eliminar el historial
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                          (Route<dynamic> route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.logout),
                      label: const Text(
                        'Cerrar Sesión',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
