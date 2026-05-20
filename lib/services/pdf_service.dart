import 'dart:typed_data';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import 'medical_pdf.dart';
import 'graphs_pdf.dart';
import 'cycle_pdf.dart';

class PdfService {
  static Future<void> generarPDFCompleto({
    required bool medico,
    required bool graficas,
    required bool ciclo,
  }) async {
    final pdf = pw.Document();

    // ================= MEDICO =================
    if (medico) {
      await MedicalPdf.addMedicalPage(pdf);
    }

    // ================= GRÁFICAS =================
    if (graficas) {
      await GraphsPdf.addGraphsPage(pdf);
    }

    // ================= CICLO =================
    if (ciclo) {
      await CyclePdf.addCyclePage(pdf);
    }

    final Uint8List bytes = await pdf.save();

    await Printing.layoutPdf(onLayout: (format) async => bytes);
  }
}
