import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:smart_receipt_scanner/app/constants/app_catagory_config.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/theme/app_colors.dart';

class ExpensePieChart extends StatelessWidget {
  final Map<String, double> data;
  const ExpensePieChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const Center(child: Text(AppStrings.noData));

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
  }
}
