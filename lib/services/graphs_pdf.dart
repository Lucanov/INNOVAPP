import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class GraphsPdf {
  static Future<void> addGraphsPage(pw.Document pdf) async {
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
                        'Gráficas e Imágenes',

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
                        'GR',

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

            // RESUMEN
            pw.Text(
              'Resumen Visual',

              style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
            ),

            pw.SizedBox(height: 10),

            pw.Text(
              'Esta sección muestra representaciones gráficas y visuales derivadas de las exploraciones realizadas dentro de Innovamamo.',
            ),

            pw.SizedBox(height: 30),

            // GRÁFICA SIMULADA
            pw.Text(
              'Historial de Revisiones',

              style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
            ),

            pw.SizedBox(height: 20),

            buildFakeChart(),

            pw.SizedBox(height: 35),

            // IMAGENES
            pw.Text(
              'Imágenes Registradas',

              style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
            ),

            pw.SizedBox(height: 20),

            pw.Wrap(
              spacing: 15,
              runSpacing: 15,

              children: [
                imagePlaceholder('Exploración 1'),

                imagePlaceholder('Exploración 2'),

                imagePlaceholder('Exploración 3'),

                imagePlaceholder('Mapa Binario'),
              ],
            ),

            pw.SizedBox(height: 40),

            // ANÁLISIS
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
                    'Análisis General',

                    style: pw.TextStyle(
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),

                  pw.SizedBox(height: 10),

                  pw.Text(
                    'Las exploraciones registradas muestran estabilidad en los resultados observados y ausencia de cambios relevantes durante el seguimiento actual.',
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 35),

            // NOTA LEGAL
            pw.Container(
              padding: const pw.EdgeInsets.all(16),

              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400),

                borderRadius: pw.BorderRadius.circular(10),
              ),

              child: pw.Text(
                'Las imágenes y gráficas mostradas tienen fines informativos y de seguimiento personal. No sustituyen una evaluación médica profesional.',

                style: const pw.TextStyle(fontSize: 11),

                textAlign: pw.TextAlign.center,
              ),
            ),
          ];
        },
      ),
    );
  }

  // GRÁFICA FALSA VISUAL

  static pw.Widget buildFakeChart() {
    final values = [60.0, 90.0, 40.0, 110.0, 70.0];

    return pw.Container(
      height: 180,

      padding: const pw.EdgeInsets.all(20),

      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,

        borderRadius: pw.BorderRadius.circular(14),
      ),

      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.end,

        mainAxisAlignment: pw.MainAxisAlignment.spaceAround,

        children:
            values.map((height) {
              return pw.Container(
                width: 28,
                height: height,

                decoration: pw.BoxDecoration(
                  color: PdfColors.pink300,

                  borderRadius: pw.BorderRadius.circular(6),
                ),
              );
            }).toList(),
      ),
    );
  }

  // PLACEHOLDER IMAGENES

  static pw.Widget imagePlaceholder(String title) {
    return pw.Column(
      children: [
        pw.Container(
          width: 120,
          height: 120,

          decoration: pw.BoxDecoration(
            color: PdfColors.grey300,

            borderRadius: pw.BorderRadius.circular(12),
          ),

          child: pw.Center(
            child: pw.Text(
              'IMG',

              style: pw.TextStyle(
                color: PdfColors.white,
                fontSize: 28,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
        ),

        pw.SizedBox(height: 8),

        pw.Text(title),
      ],
    );
  }
}
