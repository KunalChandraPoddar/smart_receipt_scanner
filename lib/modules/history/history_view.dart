import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';
import 'package:smart_receipt_scanner/modules/history/widgets/history_receipt_list.dart';
import 'package:smart_receipt_scanner/modules/history/widgets/history_search_bar.dart';
import 'package:smart_receipt_scanner/widgets/app_app_bar.dart';
import 'package:smart_receipt_scanner/widgets/app_fab_row.dart';
import 'history_controller.dart';

class HistoryView extends GetView<HistoryController> {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        Get.offAllNamed(AppRoutes.home);
      },
      child: Scaffold(
        appBar: const AppAppBar(title: AppStrings.receiptHistory),
        body: const Column(
          children: [
            HistorySearchBar(),
            Expanded(child: HistoryReceiptList()),
          ],
        ),
        floatingActionButton: const AppFloatingActionRow(), 
      ),
    );
  }
}