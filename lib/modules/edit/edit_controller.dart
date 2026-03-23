import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_catagory_config.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/modules/controllers/receipt_controller.dart';
import 'package:smart_receipt_scanner/data/model/receipt_model.dart';

class EditController extends GetxController {
  final storeController = TextEditingController();
  final dateController = TextEditingController();
  final amountController = TextEditingController();
  final gstController = TextEditingController();

  RxString selectedCategory = AppStrings.others.obs;

  final categories = [
    AppStrings.food,
    AppStrings.travel,
    AppStrings.shopping,
    AppStrings.utilities,
    AppStrings.others,
  ];

  ReceiptModel? existingReceipt;
  int? editIndex;

  @override
  void onInit() {
    super.onInit();
    final arg = Get.arguments;

    if (arg != null && arg is ReceiptModel) {
      existingReceipt = arg;
      storeController.text = arg.store;
      dateController.text = arg.date;
      amountController.text = arg.amount;
      gstController.text = arg.gst;
      selectedCategory.value = arg.category;
    } else {
      final String rawText = (arg is String) ? arg : "";
      _fillDataFromOCR(rawText);
    }
  }

  void saveReceipt() async {
    if (Get.isSnackbarOpen) Get.closeAllSnackbars();
    FocusManager.instance.primaryFocus?.unfocus();

    final receiptController = Get.find<ReceiptController>();

    if (existingReceipt != null) {
      final updated = existingReceipt!.copyWith(
        store: storeController.text,
        date: dateController.text,
        amount: amountController.text,
        gst: gstController.text,
        category: selectedCategory.value,
      );
      await receiptController.updateReceipt(updated);
    } else {
      await receiptController.addReceipt(
        store: storeController.text,
        date: dateController.text,
        amount: amountController.text,
        gst: gstController.text,
        category: selectedCategory.value,
      );
    }

    Future.delayed(const Duration(milliseconds: 100), () {
      Get.offNamedUntil(
        AppRoutes.history,
        (route) => route.settings.name == AppRoutes.home || route.isFirst,
      );
      Get.snackbar(AppStrings.success, AppStrings.receiptSaved);
    });
  }

  @override
  void onClose() {
    storeController.dispose();
    dateController.dispose();
    amountController.dispose();
    gstController.dispose();
    super.onClose();
  }

  void _fillDataFromOCR(String text) {
    storeController.text = _extractStore(text);
    amountController.text = _extractAmount(text);
    dateController.text = _extractDate(text);
    gstController.text = _extractGST(text);
    selectedCategory.value = autoCategory(storeController.text, text);
  }

  String _extractStore(String text) {
    final lines = text.split('\n');
    for (var line in lines) {
      if (line.trim().isNotEmpty && !line.contains(RegExp(r'\d'))) {
        return line.trim();
      }
    }
    return lines.isNotEmpty ? lines.first : "";
  }

  String _extractAmount(String text) {
    final regex = RegExp(
      '(${AppStrings.total}|${AppStrings.amount})[^\\d]*(\\d+\\.?\\d{0,2})',
      caseSensitive: false,
    );

    final match = regex.firstMatch(text);
    if (match != null) return match.group(2) ?? "";

    final numbers = RegExp(r'\d+\.?\d{0,2}')
        .allMatches(text)
        .map((e) => double.tryParse(e.group(0)!))
        .where((e) => e != null)
        .cast<double>()
        .toList();

    return numbers.isNotEmpty 
        ? numbers.reduce((a, b) => a > b ? a : b).toString() 
        : "";
  }

  String _extractDate(String text) {
    final regex = RegExp(r'\d{4}[-/]\d{1,2}[-/]\d{1,2}');
    final match = regex.firstMatch(text);
    return match?.group(0) ?? "";
  }

  String _extractGST(String text) {
    final regex = RegExp(
      '(${AppStrings.gst}|${AppStrings.tax})[^\\d]*(\\d+\\.?\\d{0,2})',
      caseSensitive: false,
    );
    final match = regex.firstMatch(text);
    return match?.group(2) ?? "";
  }

  String autoCategory(String store, String fullText) {
    final searchSource = ("$store $fullText").toLowerCase();
    final keywordsMap = AppCategoryConfigs.categoryKeywords;

    for (var entry in keywordsMap.entries) {
      if (entry.value.any((keyword) => searchSource.contains(keyword.toLowerCase()))) {
        return entry.key;
      }
    }
    return AppStrings.others;
  }
}
