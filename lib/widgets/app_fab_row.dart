import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';
import 'package:smart_receipt_scanner/widgets/app_fab.dart';

class AppFloatingActionRow extends StatelessWidget {
  const AppFloatingActionRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const SizedBox(width: 32),
          
          AppFab(
            heroTag: AppStrings.exportHeroTag,
            icon: Icons.file_download,
            backgroundColor: Colors.green,
            onPressed: () => Get.toNamed(AppRoutes.export),
          ),

          const Spacer(),

          AppFab(
            heroTag: AppStrings.scanHeroTag,
            icon: Icons.qr_code_scanner,
            onPressed: () => Get.toNamed(AppRoutes.scan),
          ),
        ],
      ),
    );
  }
}
