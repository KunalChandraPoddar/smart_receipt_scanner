import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/modules/scan/widgets/scan_image_preview.dart';
import 'package:smart_receipt_scanner/widgets/app_app_bar.dart';
import 'package:smart_receipt_scanner/widgets/app_button.dart';
import 'scan_controller.dart';

class ScanView extends GetView<ScanController> {
  const ScanView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        Get.back();
      },
      child: Scaffold(
        appBar: const AppAppBar(title: AppStrings.scanReceipt),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const ScanImagePreview(),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: AppStrings.captureImage,
                      icon: Icons.camera_alt,
                      onPressed: controller.captureImage,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AppButton(
                      text: AppStrings.pickFromGallery,
                      icon: Icons.photo,
                      onPressed: controller.pickFromGallery,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
