import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/foundation.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';

import 'package:smart_receipt_scanner/data/model/receipt_model.dart';
import 'receipt_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Receipts])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<int> insertReceipt(ReceiptsCompanion entry) {
    return into(receipts).insert(entry);
  }

  Future<List<ReceiptModel>> getAllReceipts() {
    return select(receipts).get();
  }

  Stream<List<ReceiptModel>> watchReceipts() {
    return select(receipts).watch();
  }

  Future<void> updateReceipt(ReceiptModel receipt) async {
    final success = await update(receipts).replace(
      ReceiptsCompanion(
        id: Value(receipt.id),
        store: Value(receipt.store),
        date: Value(receipt.date),
        amount: Value(receipt.amount),
        gst: Value(receipt.gst),
        category: Value(receipt.category),
      ),
    );

    if (!success) {
      debugPrint("Update failed for ID: ${receipt.id}");
    }
  }

  Future<int> deleteReceipt(int id) {
    return (delete(receipts)..where((tbl) => tbl.id.equals(id))).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, AppStrings.receiptSqlite));
    return NativeDatabase(file);
  });
}