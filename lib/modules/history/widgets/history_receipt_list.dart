import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';
import 'package:smart_receipt_scanner/modules/history/history_controller.dart';
import 'package:smart_receipt_scanner/widgets/receipt_title.dart';

class HistoryReceiptList extends GetView<HistoryController> {
  const HistoryReceiptList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final receipts = controller.filteredReceipts;

      if (receipts.isEmpty) {
        return const Center(child: Text(AppStrings.noReceipts, textAlign: TextAlign.center));
      }

      return ListView.builder(
        key: ValueKey(receipts.length),
        itemCount: receipts.length,
        itemBuilder: (context, index) {
          final r = receipts[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
