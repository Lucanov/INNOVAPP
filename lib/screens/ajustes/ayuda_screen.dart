import 'package:flutter/material.dart';

class AyudaScreen extends StatelessWidget {
  const AyudaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Necesita Ayuda'),
        backgroundColor: Colors.teal,
      ),

      body: const Center(
        child: Text('Pantalla de Ayuda', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
