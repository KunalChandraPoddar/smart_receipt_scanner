import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/theme/app_colors.dart';
import '../scan_controller.dart';

class ScanImagePreview extends GetView<ScanController> {
  const ScanImagePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Obx(() {
        final imageFile = controller.selectedImage.value;

        if (imageFile != null) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              imageFile,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          );
        }

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark 
                ? AppColors.boxDark 
                : AppColors.boxLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.image_search, size: 64, color: Colors.grey.shade500),
              const SizedBox(height: 12),
              const Text(
                AppStrings.noImageSelected,
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        );
      }),
    );
  }
}
