// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import '../models/usuario.dart';
import '../utils/user_data.dart';
import 'registro_screen.dart';
import 'bienvenida_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _iniciarSesion() {
    if (_formKey.currentState!.validate()) {
      final String login = _loginController.text;
      final String password = _passwordController.text;

      Usuario? usuarioEncontrado = validarCredenciales(login, password);

      if (usuarioEncontrado != null) {
        // Credenciales correctas -> Navegar a Bienvenida
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => BienvenidaScreen(usuario: usuarioEncontrado),
          ),
        );
      } else {
        // Credenciales incorrectas -> Mostrar mensaje de error
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Credenciales incorrectas. Intenta de nuevo.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Estilo de la interfaz similar a la imagen
    final Color primaryColor = Colors.deepPurple;
    final Color accentColor = Colors.pink;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            // 1. Widget Column
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Título
              Text(
                'Mi blog - Login',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 50),
              // 7. Widget Icon
              Icon(Icons.person, size: 90, color: primaryColor),
              const SizedBox(height: 40),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // 2. Widget TextField para usuario
                    TextFormField(
                      controller: _loginController,
                      decoration: const InputDecoration(
                        labelText: 'Usuario',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person_outline),
                        filled: true,
                        fillColor: Color(0xFFF7F4F9),
                      ),
                      // Validación: No debe estar vacío
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor, ingresa tu usuario.';
                        }
                        return null;
                      },
                    ),
                    // 6. Widget SizedBox
                    const SizedBox(height: 20),
                    // 3. Widget TextField para contraseña
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Contraseña',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.lock_outline),
                        filled: true,
                        fillColor: Color(0xFFF7F4F9),
                      ),
                      // Validación: No debe estar vacío
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor, ingresa tu contraseña.';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 40),
                    // 4. Widget ElevatedButton para Entrar
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: _iniciarSesion,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text(
                          'Entrar',
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // 5. Widget TextButton para Registro
              TextButton(
                onPressed: () {
                  // Navegación a la interfaz de registro
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const RegistroScreen(),
                    ),
                  );
                },
                child: Text(
                  '¿No tienes cuenta? Regístrate aquí',
                  style: TextStyle(color: accentColor, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
