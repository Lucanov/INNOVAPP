import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class SintomasScreen extends StatefulWidget {
  const SintomasScreen({super.key});

  @override
  State<SintomasScreen> createState() => _SintomasScreenState();
}

class _SintomasScreenState extends State<SintomasScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tamanoController = TextEditingController();
  final _texturaController = TextEditingController();
  final _aspectoController = TextEditingController();
  final _secrecionesController = TextEditingController();

  void _registrarSintomas() {
    if (_formKey.currentState!.validate()) {
      final sintomas = {
        'tamano': _tamanoController.text,
        'textura': _texturaController.text,
        'aspecto': _aspectoController.text,
        'secreciones': _secrecionesController.text,
        'fecha': DateTime.now().toIso8601String(),
      };

      final dbRef = FirebaseDatabase.instance.ref().child('sintomas');

      dbRef
          .push()
          .set(sintomas)
          .then((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('¡Síntomas registrados exitosamente!'),
              ),
            );
            _tamanoController.clear();
            _texturaController.clear();
            _aspectoController.clear();
            _secrecionesController.clear();
          })
          .catchError((error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error al registrar: $error')),
            );
          });
    }
  }

  @override
  void dispose() {
    _tamanoController.dispose();
    _texturaController.dispose();
    _aspectoController.dispose();
    _secrecionesController.dispose();
    super.dispose();
  }

  Widget _buildInputCard(
    String title,
    String hint,
    IconData icon,
    TextEditingController controller,
  ) {
    return Card(
      color: Colors.pink[50],
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.pink[300]),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: controller,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: hint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                fillColor: Colors.white,
                filled: true,
              ),
              validator:
                  (value) =>
                      value!.isEmpty ? 'Este campo es obligatorio' : null,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Autoexploración en el seno"),
        backgroundColor: Colors.pink[300],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildInputCard(
                "Tamaño",
                "Ej. Seno izquierdo más grande...",
                Icons.straighten,
                _tamanoController,
              ),
              _buildInputCard(
                "Textura",
                "Ej. Seno izquierdo textura lisa...",
                Icons.texture,
                _texturaController,
              ),
              _buildInputCard(
                "Aspecto",
                "Ej. Seno derecho con enrojecimiento...",
                Icons.visibility,
                _aspectoController,
              ),
              _buildInputCard(
                "Secreciones",
                "Ej. Seno derecho con secreción blanca...",
                Icons.opacity,
                _secrecionesController,
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.pink.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  "Recuerda palpar el seno en diferentes direcciones y posiciones para una mejor detección de anomalías.",
                  style: TextStyle(fontSize: 14, color: Colors.pink),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _registrarSintomas,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
                child: const Text(
                  "Registrar Síntomas",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
