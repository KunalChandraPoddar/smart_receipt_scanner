import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/theme/app_colors.dart';
import 'package:smart_receipt_scanner/widgets/app_app_bar.dart';
import 'package:smart_receipt_scanner/widgets/app_button.dart';
import 'preview_controller.dart';

class PreviewView extends GetView<PreviewController> {
  const PreviewView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(title: AppStrings.previewReceipt),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: controller.image != null
                    ? Image.file(
                        controller.image!,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        width: double.infinity,
                        color: AppColors.textPrimaryDark,
                        child: const Center(
                          child: Text(AppStrings.noImageSelected),
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: AppButton(
                    text: AppStrings.retake,
                    icon: Icons.photo,
                    onPressed: () {
                      Get.back();
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: AppButton(
                    text: AppStrings.process,
                    icon: Icons.navigate_next,
                    onPressed: () {
                      Get.toNamed(
                        AppRoutes.process,
                        arguments: controller.image,
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
