import 'package:drift/drift.dart';
import 'package:smart_receipt_scanner/data/model/receipt_model.dart';

@UseRowClass(ReceiptModel)
class Receipts extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get store => text()();
  TextColumn get date => text()();
  TextColumn get amount => text()();
  TextColumn get gst => text()();
  TextColumn get category => text()();
}