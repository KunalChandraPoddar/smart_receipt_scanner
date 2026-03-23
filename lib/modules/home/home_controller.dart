import 'package:get/get.dart';
import 'package:smart_receipt_scanner/modules/controllers/receipt_controller.dart';

class HomeController extends GetxController {
  final receiptController = Get.find<ReceiptController>();

  RxDouble totalExpense = 0.0.obs;
  RxMap<String, double> categoryData = <String, double>{}.obs;

  @override
  void onInit() {
    super.onInit();
    calculateData();
    ever(receiptController.receipts, (_) {
      calculateData();
    });
  }

  void calculateData() {
    final receipts = receiptController.receipts;

    double total = 0;
    Map<String, double> temp = {};

    for (var r in receipts) {
      double amount = double.tryParse(r.amount) ?? 0;

      total += amount;

      temp[r.category] = (temp[r.category] ?? 0) + amount;
    }

    totalExpense.value = total;
    categoryData.assignAll(temp);
  }
}
