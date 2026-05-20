import 'package:flutter/material.dart';

class RecordatoriosScreen extends StatelessWidget {
  const RecordatoriosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recordatorios'),
        backgroundColor: Colors.orange,
      ),

      body: const Center(
        child: Text(
          'Pantalla de Recordatorios',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
