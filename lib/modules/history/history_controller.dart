import 'package:get/get.dart';
import 'package:smart_receipt_scanner/data/model/receipt_model.dart';
import '../controllers/receipt_controller.dart';

class HistoryController extends GetxController {
  final receiptController = Get.find<ReceiptController>();
  RxList<ReceiptModel> filteredReceipts = <ReceiptModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    filteredReceipts.assignAll(receiptController.receipts);

    ever(receiptController.receipts, (List<ReceiptModel> all) {
      filteredReceipts.assignAll(all);
    });
  }

  void search(String query) {
    if (query.isEmpty) {
      filteredReceipts.bindStream(receiptController.db.watchReceipts());
    } else {
      filteredReceipts.assignAll(
        receiptController.receipts
            .where((r) => r.store.toLowerCase().contains(query.toLowerCase()))
            .toList(),
      );
    }
  }
}
