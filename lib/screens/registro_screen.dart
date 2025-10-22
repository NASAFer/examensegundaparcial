// lib/screens/registro_screen.dart
import 'package:flutter/material.dart';
import '../models/usuario.dart';
import '../utils/user_data.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _correoController = TextEditingController();

  // Función de validación de texto no vacío
  String? _validator(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'El campo $fieldName no puede estar vacío.';
    }
    return null;
  }

  void _registrarUsuario() {
    if (_formKey.currentState!.validate()) {
      final nuevoUsuario = Usuario(
        login: _loginController.text,
        password: _passwordController.text,
        nombre: _nombreController.text,
        correo: _correoController.text,
      );

      // 3. Interfaz de registro de usuario funcionando (agregue el usuario a la lista)
      registrarUsuario(nuevoUsuario);

      // Mostrar mensaje de éxito
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '✅ Usuario "${nuevoUsuario.login}" registrado correctamente.',
          ),
          backgroundColor: Colors.green,
        ),
      );

      // Opcional: Limpiar campos
      _loginController.clear();
      _passwordController.clear();
      _nombreController.clear();
      _correoController.clear();

      // Regresar a la pantalla de Login
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Colors.deepPurple;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Registro de Usuario'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Form(
          key: _formKey,
          child: Column(
            // 1. Widget Column
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // 4. Widget Icon para icono principal
              Icon(Icons.person_add_alt_1, size: 90, color: primaryColor),
              const SizedBox(height: 30),
              // 2. Widget TextField (para login)
              TextFormField(
                controller: _loginController,
                decoration: const InputDecoration(
                  labelText: 'Login',
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Color(0xFFF7F4F9),
                ),
                validator: (value) => _validator(value, 'Login'),
              ),
              const SizedBox(height: 20),
              // 2. Widget TextField (para password)
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Color(0xFFF7F4F9),
                ),
                validator: (value) => _validator(value, 'Password'),
              ),
              const SizedBox(height: 20),
              // 2. Widget TextField (para nombre completo)
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre completo',
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Color(0xFFF7F4F9),
                ),
                validator: (value) => _validator(value, 'Nombre completo'),
              ),
              const SizedBox(height: 20),
              // 2. Widget TextField (para correo electrónico)
              TextFormField(
                controller: _correoController,
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Color(0xFFF7F4F9),
                ),
                validator: (value) => _validator(value, 'Correo electrónico'),
              ),
              const SizedBox(height: 40),
              // 3. Widget ElevatedButton para Agregar y Cancelar
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _registrarUsuario,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar', style: TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () =>
                      Navigator.of(context).pop(), // Botón de Cancelar
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.cancel),
                  label: const Text('Cancelar', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
