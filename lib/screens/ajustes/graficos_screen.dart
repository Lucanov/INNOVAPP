import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:fl_chart/fl_chart.dart';

class GraficosScreen extends StatefulWidget {
  const GraficosScreen({super.key});

  @override
  State<GraficosScreen> createState() => _GraficosScreenState();
}

class _GraficosScreenState extends State<GraficosScreen> {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  final List<String> severidades = ['Leve', 'Moderado', 'Severo'];

  Map<String, int> conteoSintomas = {'Leve': 0, 'Moderado': 0, 'Severo': 0};

  bool cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  Future<void> _cargarDatos() async {
    if (uid == null) return;

    final ref = FirebaseDatabase.instance.ref('usuarios/$uid/sintomas');

    final snapshot = await ref.get();

    if (snapshot.exists) {
      final datos = snapshot.value as Map<dynamic, dynamic>;

      final Map<String, int> nuevosConteos = {
        'Leve': 0,
        'Moderado': 0,
        'Severo': 0,
      };

      datos.forEach((key, value) {
        final severidad = value['severidad'] ?? 'Leve';
        if (nuevosConteos.containsKey(severidad)) {
          nuevosConteos[severidad] = nuevosConteos[severidad]! + 1;
        }
      });

      setState(() {
        conteoSintomas = nuevosConteos;
        cargando = false;
      });
    } else {
      setState(() {
        cargando = false;
      });
    }
  }

  List<PieChartSectionData> _crearSecciones() {
    final colores = [Colors.green, Colors.orange, Colors.red];

    return List.generate(3, (i) {
      final valor = conteoSintomas[severidades[i]]!.toDouble();
      return PieChartSectionData(
        color: colores[i],
        value: valor,
        title: '${severidades[i]}: ${valor.toInt()}',
        radius: 60,
        titleStyle: const TextStyle(fontSize: 14, color: Colors.white),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gráficos de Síntomas")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child:
            cargando
                ? const Center(child: CircularProgressIndicator())
                : Column(
                  children: [
                    const Text(
                      "Distribución de severidad de síntomas",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    AspectRatio(
                      aspectRatio: 1.2,
                      child: PieChart(
                        PieChartData(
                          sections: _crearSecciones(),
                          centerSpaceRadius: 40,
                          sectionsSpace: 2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    const Text(
                      "Los síntomas se agrupan por severidad según el historial registrado.",
                      style: TextStyle(fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
      ),
    );
  }
}
