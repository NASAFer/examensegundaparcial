// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Examen Segunda Parcial Login',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3:
            false, // Usamos false para un look más clásico de Material 2 que se acerca más a las imágenes
      ),
      home: const LoginScreen(),
    );
  }
}
