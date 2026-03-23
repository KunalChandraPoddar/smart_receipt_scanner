import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_catagory_config.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/theme/app_colors.dart';
import 'package:smart_receipt_scanner/modules/home/home_controller.dart';

class ExpenseChartSection extends GetView<HomeController> {
  const ExpenseChartSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 170,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark 
                ? AppColors.boxDark
                : AppColors.boxLight,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Obx(() {
            final data = controller.categoryData;
            if (data.isEmpty) {
              return const Center(child: Text(AppStrings.noData));
            }
            return PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 30,
                sections: data.entries.map((e) => PieChartSectionData(
                  value: e.value,
                  title: "${e.key}\n₹${e.value.toStringAsFixed(0)}",
                  radius: 50,
                  color: AppCategoryConfigs.getColor(e.key), 
                  titleStyle: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimaryDark,
                  ),
                )).toList(),
              ),
            );
          }),
        ),
        const SizedBox(height: 12),
        Obx(
          () => Wrap(
            spacing: 12,
            runSpacing: 8,
            children: controller.categoryData.keys.map((key) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppCategoryConfigs.getColor(key), 
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 6),
                Text(key, style: const TextStyle(fontSize: 13)),
              ],
            )).toList(),
          ),
        ),
      ],
    );
  }
}
