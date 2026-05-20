// TODO Implement this library.
import 'package:flutter/material.dart';
import 'resultados_screen.dart';

class ConexionScreen extends StatelessWidget {
  const ConexionScreen({super.key});

  final List<Map<String, String>> dispositivos = const [
    {'nombre': 'Guante Innovamamo 01', 'id': 'G01'},
    {'nombre': 'Guante Innovamamo 02', 'id': 'G02'},
    {'nombre': 'Guante Innovamamo 03', 'id': 'G03'},
  ];

  void _conectarDispositivo(BuildContext context, String id) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ResultadosScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Conexión a Dispositivo')),
      backgroundColor: Colors.pink[50],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Selecciona un dispositivo para conectarte',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: dispositivos.length,
                itemBuilder: (context, index) {
                  final dispositivo = dispositivos[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: ListTile(
                      leading: const Icon(
                        Icons.medical_services,
                        color: Colors.teal,
                      ),
                      title: Text(
                        dispositivo['nombre']!,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('ID: ${dispositivo['id']}'),
                      trailing: const Icon(
                        Icons.bluetooth_connected,
                        color: Colors.teal,
                      ),
                      onTap:
                          () =>
                              _conectarDispositivo(context, dispositivo['id']!),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
