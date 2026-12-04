// Author::ImaadUllahKhanYameen
// Offline PDF reports. Fonts are bundled; nothing is downloaded.
// Latin text only for now: Urdu / Pashto PDF shaping still needs work.
import 'package:flutter/services.dart' show Uint8List, rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../core/time/pk_time.dart';

Future<void> sharePdfReport({
  required String title,
  required String subtitle,
  required List<String> headers,
  required List<List<String>> rows,
  required String fileName,
  List<String> summary = const [],
}) async {
  final bytes = await buildPdfReport(title: title, subtitle: subtitle, headers: headers, rows: rows, summary: summary);
  // Opens Android's share sheet (save to Files, WhatsApp, email); no storage permission.
  await Printing.sharePdf(bytes: bytes, filename: fileName);
}

Future<Uint8List> buildPdfReport({
  required String title,
  required String subtitle,
  required List<String> headers,
  required List<List<String>> rows,
  List<String> summary = const [],
}) async {
  final regular = pw.Font.ttf(await rootBundle.load('assets/fonts/Inter-Regular.ttf'));
  final bold = pw.Font.ttf(await rootBundle.load('assets/fonts/Inter-Bold.ttf'));
  final now = DateTime.now();
  final doc = pw.Document(theme: pw.ThemeData.withFont(base: regular, bold: bold));
  doc.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    maxPages: 400,
    footer: (c) => pw.Align(
      alignment: pw.Alignment.centerRight,
      child: pw.Text('Page ${c.pageNumber} of ${c.pagesCount}', style: const pw.TextStyle(fontSize: 8)),
    ),
    build: (c) => [
      pw.Text(title, style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
      pw.Text(subtitle),
      pw.Text('Made ${pkDateLabel(now)} ${pkTimeLabel(now, seconds: false)}', style: const pw.TextStyle(fontSize: 8)),
      pw.SizedBox(height: 10),
      for (final s in summary) pw.Text(s),
      pw.SizedBox(height: 10),
      pw.TableHelper.fromTextArray(headers: headers, data: rows, cellStyle: const pw.TextStyle(fontSize: 9)),
    ],
  ));
  return doc.save();
}
