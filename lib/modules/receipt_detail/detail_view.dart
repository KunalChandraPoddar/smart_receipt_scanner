import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/theme/app_colors.dart';
import 'package:smart_receipt_scanner/modules/receipt_detail/widgets/detail_tile.dart';
import 'package:smart_receipt_scanner/widgets/app_app_bar.dart';
import 'package:smart_receipt_scanner/widgets/app_button.dart';
import 'detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final r = controller.receipt;

    return Scaffold(
      appBar: const AppAppBar(title: AppStrings.receiptDetails),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DetailTile(title: AppStrings.store, value: r.store),
            DetailTile(title: AppStrings.date, value: r.date),
            DetailTile(title: AppStrings.amount, value: "₹${r.amount}"),
            DetailTile(title: AppStrings.gst, value: "₹${r.gst}"),
            DetailTile(title: AppStrings.category, value: r.category),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: AppButton(
                    text: AppStrings.edit,
                    icon: Icons.edit,
                    onPressed: () => Get.toNamed(AppRoutes.edit, arguments: r),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: AppButton(
                    text: AppStrings.delete,
                    icon: Icons.delete_forever,
                    onPressed: () => _showDeleteDialog(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog() {
    Get.defaultDialog(
      title: AppStrings.deleteReceipt,
      middleText: AppStrings.confirmDelete,
      textConfirm: AppStrings.delete,
      textCancel: AppStrings.cancel,
      confirmTextColor: AppColors.textPrimaryDark,
      buttonColor: AppColors.error,
      onConfirm: () {
        Get.back();
        controller.deleteReceipt();
      },
    );
  }
}