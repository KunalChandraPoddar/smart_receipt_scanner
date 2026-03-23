import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/modules/controllers/receipt_controller.dart';
import '../../data/model/receipt_model.dart';

class DetailController extends GetxController {
  late ReceiptModel receipt;

  @override
  void onInit() {
    super.onInit();
    receipt = Get.arguments;
  }

  void deleteReceipt() {
    final receiptController = Get.find<ReceiptController>();

    receiptController.deleteReceipt(receipt.id);

    Get.back();
    Get.snackbar(AppStrings.deleted, AppStrings.removedSuccess);
  }
}
