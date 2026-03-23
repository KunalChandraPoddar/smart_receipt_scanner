import 'package:get/get.dart';
import 'package:smart_receipt_scanner/data/local/databases/app_database.dart';
import 'package:smart_receipt_scanner/modules/controllers/receipt_controller.dart';
import 'package:smart_receipt_scanner/modules/controllers/theme_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    
    Get.put(AppDatabase(), permanent: true);

    Get.put(ReceiptController(), permanent: true);

    Get.lazyPut<ThemeController>(() => ThemeController(), fenix: true);
  }
}