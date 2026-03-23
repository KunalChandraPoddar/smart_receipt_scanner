class ReceiptModel {
  final int id;
  final String store;
  final String date;
  final String amount;
  final String gst;
  final String category;

  ReceiptModel({
    required this.id,
    required this.store,
    required this.date,
    required this.amount,
    required this.gst,
    required this.category,
  });

  ReceiptModel copyWith({
    int? id,
    String? store,
    String? date,
    String? amount,
    String? gst,
    String? category,
  }) {
    return ReceiptModel(
      id: id ?? this.id,
      store: store ?? this.store,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      gst: gst ?? this.gst,
      category: category ?? this.category,
    );
  }
}
