import 'package:flutter/material.dart';

class CicloScreen extends StatelessWidget {
  const CicloScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ciclo Menstrual'),
        backgroundColor: Colors.deepPurple,
      ),

      body: const Center(
        child: Text(
          'Pantalla de Ciclo Menstrual',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
