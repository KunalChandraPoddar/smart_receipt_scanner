import 'package:flutter/material.dart';

class ReceiptTile extends StatelessWidget {
  final String title;
  final String amount;
  final VoidCallback onTap;

  const ReceiptTile({
    super.key,
    required this.title,
    required this.amount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.receipt),
        title: Text(title),
        trailing: Text(
          amount,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}