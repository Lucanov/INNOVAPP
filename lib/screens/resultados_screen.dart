import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class ResultadosScreen extends StatefulWidget {
  const ResultadosScreen({super.key});

  @override
  State<ResultadosScreen> createState() => _ResultadosScreenState();
}

class _ResultadosScreenState extends State<ResultadosScreen> {
  final user = FirebaseAuth.instance.currentUser;
  List<List<int>>? matriz;
  ui.Image? imagenGenerada;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _verificarDatos();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Future<void> _verificarDatos() async {
    if (user == null) return;

    final dbRef = FirebaseDatabase.instance.ref('resultados/matriz');
    final snapshot = await dbRef.get();

    if (snapshot.exists && snapshot.children.length >= 15) {
      List<int> datos = List.generate(15, (i) {
        return int.tryParse(snapshot.child('$i').value.toString()) ?? 0;
      });

      List<List<int>> nuevaMatriz = List.generate(3, (fila) {
        return List.generate(5, (col) => datos[fila * 5 + col]);
      });

      ui.Image nuevaImagen = await _crearImagenDesdeMatriz(nuevaMatriz);

      setState(() {
        matriz = nuevaMatriz;
        imagenGenerada = nuevaImagen;
      });

      timer?.cancel();
    }
  }

  Future<ui.Image> _crearImagenDesdeMatriz(List<List<int>> matriz) async {
    int alto = matriz.length;
    int ancho = matriz[0].length;
    final pixels = Uint8List(ancho * alto * 4);

    for (int y = 0; y < alto; y++) {
      for (int x = 0; x < ancho; x++) {
        int index = (y * ancho + x) * 4;
        bool esBlanco = matriz[y][x] == 1;
        pixels[index + 0] = esBlanco ? 255 : 0;
        pixels[index + 1] = esBlanco ? 255 : 0;
        pixels[index + 2] = esBlanco ? 255 : 0;
        pixels[index + 3] = 255;
      }
    }

    final completer = Completer<ui.Image>();
    ui.decodeImageFromPixels(
      pixels,
      ancho,
      alto,
      ui.PixelFormat.rgba8888,
      completer.complete,
    );
    return completer.future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resultados')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child:
              imagenGenerada == null
                  ? const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text('Esperando resultados del guante...'),
                    ],
                  )
                  : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Imagen generada desde guante',
                        style: TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: 200,
                        height: 120,
                        child: RawImage(
                          image: imagenGenerada,
                          fit: BoxFit.fill,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Imagen generada del ultrasonido por innovamamo.',
                        style: TextStyle(fontSize: 14),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
        ),
      ),
    );
  }
}
