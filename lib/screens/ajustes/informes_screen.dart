import 'package:flutter/material.dart';
import '../../services/pdf_service.dart';

class InformesScreen extends StatefulWidget {
  const InformesScreen({super.key});

  @override
  State<InformesScreen> createState() => _InformesScreenState();
}

class _InformesScreenState extends State<InformesScreen> {
  void mostrarOpcionesPDF() {
    bool medico = false;
    bool graficas = false;
    bool ciclo = false;

    showDialog(
      context: context,

      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),

              title: const Text('Selecciona informes'),

              content: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  CheckboxListTile(
                    value: medico,

                    activeColor: Colors.pink,

                    title: const Text('Informe Médico'),

                    onChanged: (value) {
                      setState(() {
                        medico = value!;
                      });
                    },
                  ),

                  CheckboxListTile(
                    value: graficas,

                    activeColor: Colors.pink,

                    title: const Text('Gráficas e Imágenes'),

                    onChanged: (value) {
                      setState(() {
                        graficas = value!;
                      });
                    },
                  ),

                  CheckboxListTile(
                    value: ciclo,

                    activeColor: Colors.pink,

                    title: const Text('Ciclo Menstrual'),

                    onChanged: (value) {
                      setState(() {
                        ciclo = value!;
                      });
                    },
                  ),
                ],
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: const Text('Cancelar'),
                ),

                ElevatedButton.icon(
                  onPressed: () async {
                    Navigator.pop(context);

                    await PdfService.generarPDFCompleto(
                      medico: medico,
                      graficas: graficas,
                      ciclo: ciclo,
                    );
                  },

                  style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),

                  icon: const Icon(Icons.download, color: Colors.white),

                  label: const Text(
                    'Generar PDF',

                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE6EC),

      appBar: AppBar(
        title: const Text('Informes'),

        backgroundColor: Colors.pink[300],

        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // TARJETA PRINCIPAL
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.pink.shade300, Colors.pink.shade200],
                ),

                borderRadius: BorderRadius.circular(30),

                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.shade100,
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    'Estado General',

                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Sin anomalías detectadas',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Icon(Icons.calendar_month, color: Colors.white),

                      const SizedBox(width: 10),

                      const Text(
                        'Última revisión: hace 5 días',

                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // CICLO MENSTRUAL
            Text(
              'Ciclo Menstrual',

              style: TextStyle(
                color: Colors.pink.shade700,

                fontSize: 22,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(24),
              ),

              child: Column(
                children: [
                  infoRow(Icons.water_drop, 'Último periodo', '12 Mayo 2026'),

                  const Divider(),

                  infoRow(Icons.timelapse, 'Duración promedio', '5 días'),

                  const Divider(),

                  infoRow(Icons.favorite, 'Próximo periodo', '8 Junio 2026'),

                  const Divider(),

                  infoRow(Icons.auto_graph, 'Ventana fértil', '20 - 25 Mayo'),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // SÍNTOMAS
            Text(
              'Síntomas Registrados',

              style: TextStyle(
                color: Colors.pink.shade700,

                fontSize: 22,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            infoCard(
              icon: Icons.health_and_safety,

              title: 'Textura',

              subtitle: 'Sin cambios detectados',
            ),

            infoCard(
              icon: Icons.water_drop,

              title: 'Secreciones',

              subtitle: 'No registradas',
            ),

            infoCard(
              icon: Icons.brightness_1,

              title: 'Bultos',

              subtitle: 'No detectados',
            ),

            const SizedBox(height: 30),

            // RECOMENDACIONES
            Text(
              'Recomendaciones',

              style: TextStyle(
                color: Colors.pink.shade700,

                fontSize: 22,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            recommendationTile('Realizar autoexploración mensual'),

            recommendationTile('Consultar a un médico ante cambios visibles'),

            recommendationTile('Mantener seguimiento constante'),

            const SizedBox(height: 35),

            // BOTÓN PDF
            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                onPressed: mostrarOpcionesPDF,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,

                  padding: const EdgeInsets.symmetric(vertical: 18),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                icon: const Icon(Icons.download, color: Colors.white),

                label: const Text(
                  'Descargar Informes',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Colors.pink.shade100,

          child: Icon(icon, color: Colors.pink),
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),

              Text(value),
            ],
          ),
        ),
      ],
    );
  }

  Widget infoCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        children: [
          CircleAvatar(
            radius: 26,

            backgroundColor: Colors.pink.shade100,

            child: Icon(icon, color: Colors.pink),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),

                const SizedBox(height: 4),

                Text(subtitle),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget recommendationTile(String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(
        children: [
          Icon(Icons.check_circle, color: Colors.green.shade400),

          const SizedBox(width: 12),

          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
