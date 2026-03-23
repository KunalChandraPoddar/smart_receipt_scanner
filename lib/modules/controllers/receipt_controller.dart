import 'package:get/get.dart' hide Value;
import 'package:drift/drift.dart';
import 'package:smart_receipt_scanner/data/local/databases/app_database.dart';
import 'package:smart_receipt_scanner/data/model/receipt_model.dart';

class ReceiptController extends GetxController {
  final db = Get.find<AppDatabase>();
  RxList<ReceiptModel> receipts = <ReceiptModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    db.watchReceipts().listen((data) {
      receipts.value = data;
    });
  }

  Future<void> addReceipt({
    required String store,
    required String date,
    required String amount,
    required String gst,
    required String category,
  }) async {
    await db.insertReceipt(
      ReceiptsCompanion.insert(
        store: store,
        date: date,
        amount: amount,
        gst: gst,
        category: category,
      ),
    );
  }

Future<void> updateReceipt(ReceiptModel receipt) async {
  await db.into(db.receipts).insertOnConflictUpdate(
    ReceiptsCompanion(
      id: Value(receipt.id),
      store: Value(receipt.store),
      date: Value(receipt.date),
      amount: Value(receipt.amount),
      gst: Value(receipt.gst),
      category: Value(receipt.category),
    ),
  );
}

  Future<void> deleteReceipt(int id) async {
    await db.deleteReceipt(id);
  }
}
