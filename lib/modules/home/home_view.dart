import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/widgets/app_app_bar.dart';
import 'package:smart_receipt_scanner/modules/home/widgets/expense_chart_section.dart';
import 'package:smart_receipt_scanner/modules/home/widgets/expense_summery_card.dart';
import 'package:smart_receipt_scanner/modules/home/widgets/recent_receipt_header.dart';
import 'package:smart_receipt_scanner/modules/home/widgets/recent_receipt_list.dart';
import 'package:smart_receipt_scanner/widgets/app_fab_row.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: AppStrings.dashboard),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const Text(AppStrings.hello, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            
            const ExpenseSummaryCard(),
            const SizedBox(height: 15),
            
            const ExpenseChartSection(),
            const SizedBox(height: 8),
            
            const RecentReceiptsHeader(),
            const SizedBox(height: 10),
            
            const RecentReceiptsList(),
          ],
        ),
      ),
      floatingActionButton: const AppFloatingActionRow(),
    );
  }
}