import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class CyclePdf {
  static Future<void> addCyclePage(pw.Document pdf) async {
    pdf.addPage(
      pw.MultiPage(
        pageTheme: pw.PageTheme(margin: const pw.EdgeInsets.all(32)),

        build: (context) {
          return [
            // HEADER
            pw.Container(
              padding: const pw.EdgeInsets.all(20),

              decoration: pw.BoxDecoration(
                color: PdfColors.pink100,

                borderRadius: pw.BorderRadius.circular(12),
              ),

              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,

                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,

                    children: [
                      pw.Text(
                        'INNOVAMAMO',

                        style: pw.TextStyle(
                          fontSize: 28,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.pink700,
                        ),
                      ),

                      pw.SizedBox(height: 5),

                      pw.Text(
                        'Seguimiento de Ciclo Menstrual',

                        style: const pw.TextStyle(fontSize: 14),
                      ),
                    ],
                  ),

                  pw.Container(
                    width: 55,
                    height: 55,

                    decoration: const pw.BoxDecoration(
                      color: PdfColors.pink300,
                      shape: pw.BoxShape.circle,
                    ),

                    child: pw.Center(
                      child: pw.Text(
                        'CM',

                        style: pw.TextStyle(
                          color: PdfColors.white,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 35),

            // DATOS GENERALES
            pw.Text(
              'Información del Ciclo',

              style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
            ),

            pw.Divider(),

            pw.SizedBox(height: 15),

            buildInfoCard(
              'Último periodo registrado',
              '12 Mayo 2026',
              PdfColors.pink200,
            ),

            buildInfoCard('Duración promedio', '5 días', PdfColors.purple100),

            buildInfoCard('Promedio del ciclo', '28 días', PdfColors.red100),

            buildInfoCard(
              'Próximo periodo estimado',
              '8 Junio 2026',
              PdfColors.orange100,
            ),

            buildInfoCard(
              'Ventana fértil estimada',
              '20 - 25 Mayo',
              PdfColors.green100,
            ),

            pw.SizedBox(height: 35),

            // SÍNTOMAS
            pw.Text(
              'Síntomas Asociados',

              style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
            ),

            pw.Divider(),

            pw.SizedBox(height: 20),

            symptomTile('Sensibilidad en senos'),

            symptomTile('Cambios hormonales leves'),

            symptomTile('Fatiga ocasional'),

            symptomTile('Dolor abdominal moderado'),

            pw.SizedBox(height: 35),

            // CALENDARIO VISUAL
            pw.Text(
              'Seguimiento Mensual',

              style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
            ),

            pw.SizedBox(height: 20),

            buildMiniCalendar(),

            pw.SizedBox(height: 40),

            // RECOMENDACIONES
            pw.Container(
              padding: const pw.EdgeInsets.all(20),

              decoration: pw.BoxDecoration(
                color: PdfColors.grey100,

                borderRadius: pw.BorderRadius.circular(12),
              ),

              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,

                children: [
                  pw.Text(
                    'Recomendaciones',

                    style: pw.TextStyle(
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),

                  pw.SizedBox(height: 12),

                  recommendation('Mantener seguimiento constante del ciclo.'),

                  recommendation('Registrar cambios físicos o emocionales.'),

                  recommendation(
                    'Consultar a un especialista ante irregularidades persistentes.',
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 40),

            // DISCLAIMER
            pw.Container(
              padding: const pw.EdgeInsets.all(16),

              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400),

                borderRadius: pw.BorderRadius.circular(10),
              ),

              child: pw.Text(
                'La información mostrada es únicamente de apoyo para seguimiento personal y no constituye un diagnóstico médico.',

                style: const pw.TextStyle(fontSize: 11),

                textAlign: pw.TextAlign.center,
              ),
            ),
          ];
        },
      ),
    );
  }

  // TARJETAS

  static pw.Widget buildInfoCard(String title, String value, PdfColor color) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 14),

      padding: const pw.EdgeInsets.all(16),

      decoration: pw.BoxDecoration(
        color: color,

        borderRadius: pw.BorderRadius.circular(12),
      ),

      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,

        children: [
          pw.Text(title, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),

          pw.Text(value),
        ],
      ),
    );
  }

  // SINTOMAS

  static pw.Widget symptomTile(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),

      child: pw.Row(
        children: [
          pw.Container(
            width: 10,
            height: 10,

            decoration: const pw.BoxDecoration(
              color: PdfColors.pink400,
              shape: pw.BoxShape.circle,
            ),
          ),

          pw.SizedBox(width: 10),

          pw.Text(text),
        ],
      ),
    );
  }

  // RECOMENDACIONES

  static pw.Widget recommendation(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 10),

      child: pw.Row(
        children: [
          pw.Text('• ', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),

          pw.Expanded(child: pw.Text(text)),
        ],
      ),
    );
  }

  // CALENDARIO VISUAL

  static pw.Widget buildMiniCalendar() {
    final days = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceAround,

      children: List.generate(7, (index) {
        return pw.Column(
          children: [
            pw.Text(
              days[index],

              style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),

            pw.SizedBox(height: 10),

            pw.Container(
              width: 30,
              height: 30,

              decoration: pw.BoxDecoration(
                color:
                    index == 2 || index == 3
                        ? PdfColors.pink300
                        : PdfColors.grey300,

                shape: pw.BoxShape.circle,
              ),

              child: pw.Center(
                child: pw.Text(
                  '${index + 12}',

                  style: pw.TextStyle(color: PdfColors.white),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
