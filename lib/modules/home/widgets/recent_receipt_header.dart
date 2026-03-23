import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';

class RecentReceiptsHeader extends StatelessWidget {
  const RecentReceiptsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          AppStrings.recentReceipt,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        TextButton(
          onPressed: () {
            Get.toNamed(AppRoutes.history);
          },
          child: const Text(AppStrings.viewAll),
        ),
      ],
    );
  }
}
