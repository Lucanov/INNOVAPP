import 'package:flutter/material.dart';

class TutorialesScreen extends StatelessWidget {
  const TutorialesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tutoriales'),
        backgroundColor: Colors.redAccent,
      ),

      body: const Center(
        child: Text('Pantalla de Tutoriales', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
