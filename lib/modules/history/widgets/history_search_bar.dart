import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/modules/history/history_controller.dart';

class HistorySearchBar extends GetView<HistoryController> {
  const HistorySearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        onChanged: controller.search,
        decoration: const InputDecoration(
          hintText: AppStrings.searchReceipts,
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
