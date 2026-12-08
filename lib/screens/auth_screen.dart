import 'package:flutter/material.dart';
import 'bienvenida_screen.dart';
import 'catalogo_screen.dart';

class AuthScreen extends StatelessWidget {
  final bool esRegistro;

  const AuthScreen({super.key, required this.esRegistro});

  void _volverAlInicio(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const BienvenidaScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(esRegistro ? 'Registrarse' : 'Iniciar sesión'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            tooltip: 'Volver al inicio',
            onPressed: () => _volverAlInicio(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            if (esRegistro) ...[
              const TextField(
                decoration: InputDecoration(labelText: 'Nombre o nick'),
              ),
              const SizedBox(height: 12),
            ],
            const TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(labelText: 'Correo electrónico'),
            ),
            const SizedBox(height: 12),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(labelText: 'Contraseña'),
            ),
            if (esRegistro) ...[
              const SizedBox(height: 12),
              const TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Edad'),
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CatalogoScreen(),
                    ),
                  );
                },
                child: Text(esRegistro ? 'Crear cuenta' : 'Entrar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}