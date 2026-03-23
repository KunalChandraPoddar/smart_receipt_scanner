import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/widgets/app_app_bar.dart';
import 'export_controller.dart';

class ExportView extends GetView<ExportController> {
  const ExportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: AppStrings.exportReports),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 60),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: controller.exportPDF,
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text(AppStrings.exportPDF),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: controller.exportCSV,
                icon: const Icon(Icons.table_chart),
                label: const Text(AppStrings.exportCSV),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
