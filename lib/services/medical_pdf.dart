import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:flutter/services.dart';

class MedicalPdf {
  static Future<void> addMedicalPage(pw.Document pdf) async {
    final logoBytes = await rootBundle.load('assets/images/logo.png');
    final logo = pw.MemoryImage(logoBytes.buffer.asUint8List());

    final ultraBytes = await rootBundle.load('assets/images/ultrasonido.png');
    final ultrasonido = pw.MemoryImage(ultraBytes.buffer.asUint8List());

    pdf.addPage(
      pw.MultiPage(
        pageTheme: const pw.PageTheme(margin: pw.EdgeInsets.all(32)),

        build: (context) {
          return [
            // ================= HEADER =================
            pw.Container(
              padding: const pw.EdgeInsets.all(18),
              decoration: pw.BoxDecoration(
                color: PdfColors.pink100,
                borderRadius: pw.BorderRadius.circular(14),
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Row(
                    children: [
                      pw.Image(logo, width: 60, height: 60),
                      pw.SizedBox(width: 15),

                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            'INNOVAMAMO',
                            style: pw.TextStyle(
                              fontSize: 24,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.pink700,
                            ),
                          ),
                          pw.Text(
                            'Reporte Médico de Autoexploración',
                            style: const pw.TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),

                  pw.Container(
                    padding: const pw.EdgeInsets.all(10),
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.white,
                      shape: pw.BoxShape.circle,
                    ),
                    child: pw.Text(
                      'IM',
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.pink700,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 25),

            // ================= DATOS =================
            sectionTitle('Datos del Paciente'),

            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey400),
              children: [
                tableRow('Nombre', 'Usuario Demo'),
                tableRow('Edad', '38 años'),
                tableRow('Peso', '85 kg'),
                tableRow('Estatura', '170 cm'),
                tableRow('Fecha', '17 Mayo 2026'),
              ],
            ),

            pw.SizedBox(height: 25),

            // ================= ULTRASONIDO =================
            sectionTitle('Ultrasonido Registrado'),

            pw.Container(
              padding: const pw.EdgeInsets.all(15),
              decoration: pw.BoxDecoration(
                color: PdfColors.grey100,
                borderRadius: pw.BorderRadius.circular(14),
              ),
              child: pw.Column(
                children: [
                  pw.Image(
                    ultrasonido,
                    width: 300,
                    height: 300,
                    fit: pw.BoxFit.cover,
                  ),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    'Imagen de ultrasonido generada desde el sistema Innovamamo.',
                    style: const pw.TextStyle(fontSize: 10),
                    textAlign: pw.TextAlign.center,
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 25),

            // ================= OBSERVACIONES =================
            sectionTitle('Observaciones Clínicas'),

            pw.Text(
              'No se detectan anomalías relevantes en la exploración actual. La textura del tejido es uniforme sin alteraciones visibles.',
            ),

            pw.SizedBox(height: 20),

            // ================= RESULTADOS =================
            sectionTitle('Resultados'),

            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey400),
              children: [
                tableHeader(),
                tableRow('Textura', 'Normal'),
                tableRow('Bultos', 'No detectados'),
                tableRow('Dolor', 'Leve'),
                tableRow('Secreción', 'No'),
              ],
            ),

            pw.SizedBox(height: 25),

            // ================= RECOMENDACIONES =================
            sectionTitle('Recomendaciones'),

            bullet('Realizar autoexploración una vez al mes'),
            bullet('Acudir a revisión médica ante cambios'),
            bullet('Mantener seguimiento constante en la app'),

            pw.SizedBox(height: 30),

            pw.Divider(),

            pw.SizedBox(height: 10),

            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text('Innovamamo © 2026'),
                pw.Text('Reporte generado automáticamente'),
              ],
            ),
          ];
        },
      ),
    );
  }

  // ================= HELPERS =================

  static pw.Widget sectionTitle(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 10),
      child: pw.Text(
        text,
        style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
      ),
    );
  }

  static pw.TableRow tableHeader() {
    return pw.TableRow(
      decoration: const pw.BoxDecoration(color: PdfColors.pink100),
      children: [cell('Parámetro', bold: true), cell('Resultado', bold: true)],
    );
  }

  static pw.TableRow tableRow(String a, String b) {
    return pw.TableRow(children: [cell(a), cell(b)]);
  }

  static pw.Widget cell(String text, {bool bold = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
      ),
    );
  }

  static pw.Widget bullet(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Row(
        children: [pw.Text('• '), pw.Expanded(child: pw.Text(text))],
      ),
    );
  }
}
