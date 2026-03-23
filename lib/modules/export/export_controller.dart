import 'dart:io';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import '../controllers/receipt_controller.dart';
import 'package:csv/csv.dart';
import 'package:share_plus/share_plus.dart';

class ExportController extends GetxController {
  final receiptController = Get.find<ReceiptController>();

  Future<void> exportPDF() async {
    if (receiptController.receipts.isEmpty) {
      Get.snackbar(AppStrings.error, AppStrings.noDataToExport);
      return;
    }

    try {
      final pdf = pw.Document();
      final fontData = await rootBundle.load("lib/assets/fonts/NotoSans-Regular.ttf");
      final ttf = pw.Font.ttf(fontData);

      pdf.addPage(
        pw.Page(
          build: (context) => pw.Column(
            children: receiptController.receipts.map((r) {
              return pw.Text(
                "${r.store} - ${r.date} - \u20B9${r.amount}",
                style: pw.TextStyle(font: ttf),
              );
            }).toList(),
          ),
        ),
      );

      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final filePath = "${tempDir.path}/receipts_$timestamp.pdf";
      final file = File(filePath);

      await file.writeAsBytes(await pdf.save());
      await Share.shareXFiles([XFile(filePath)], text: AppStrings.receiptReport);

      Get.snackbar(AppStrings.success, AppStrings.pdfSaved);
    } catch (e) {
      Get.snackbar(AppStrings.error, "Export failed: $e");
    }
  }

  Future<void> exportCSV() async {
    if (receiptController.receipts.isEmpty) {
      Get.snackbar(AppStrings.error, AppStrings.noDataToExport);
      return;
    }

    try {
      List<List<String>> data = [
        [
          AppStrings.store,
          AppStrings.date,
          AppStrings.amount,
          AppStrings.gst,
          AppStrings.category,
        ],
      ];

      for (var r in receiptController.receipts) {
        data.add([r.store, r.date, r.amount, r.gst, r.category]);
      }

      String csvData = const ListToCsvConverter().convert(data);

      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final filePath = "${tempDir.path}/${AppStrings.csvPrefix}$timestamp.csv";
      final file = File(filePath);

      await file.writeAsString(csvData);
      await Share.shareXFiles([XFile(filePath)], text: AppStrings.receiptReport);

      Get.snackbar(AppStrings.success, AppStrings.csvSaved);
    } catch (e) {
      Get.snackbar(AppStrings.error, "Export failed: $e");
    }
  }
}
