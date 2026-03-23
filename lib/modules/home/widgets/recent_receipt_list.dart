import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';
import 'package:smart_receipt_scanner/modules/home/home_controller.dart';
import 'package:smart_receipt_scanner/widgets/receipt_title.dart';

class RecentReceiptsList extends GetView<HomeController> {
  const RecentReceiptsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final receipts = controller.receiptController.receipts;
      if (receipts.isEmpty) {
        return const Center(child: Text(AppStrings.noReceiptYet));
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: receipts.length > 3 ? 3 : receipts.length,
        itemBuilder: (context, index) {
          final r = receipts[receipts.length - 1 - index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: ReceiptTile(
              title: r.store,
              amount: "₹${r.amount}",
              onTap: () {
                Get.toNamed(AppRoutes.detail, arguments: r);
              },
            ),
          );
        },
      );
    });
  }
}
