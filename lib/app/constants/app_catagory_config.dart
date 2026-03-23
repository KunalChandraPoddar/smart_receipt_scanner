import 'package:flutter/material.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';

class AppCategoryConfigs {
  static Map<String, Color> get categoryColors => {
    AppStrings.food: Colors.orange,
    AppStrings.travel: Colors.blue,
    AppStrings.shopping: Colors.purple,
    AppStrings.utilities: Colors.green,
    AppStrings.others: Colors.grey,
  };

  static Map<String, List<String>> get categoryKeywords => {
    AppStrings.food: ['dominos', 'pizza', 'restaurant', 'cafe', 'mcdonald', 'kfc', 'burger', 'swiggy', 'zomato', 'bakery'],
    AppStrings.travel: ['uber', 'ola', 'taxi', 'petrol', 'fuel', 'shell', 'irctc', 'indigo', 'railway', 'metro'],
    AppStrings.shopping: ['amazon', 'flipkart', 'reliance', 'mall', 'mart', 'dmart', 'zara', 'h&m', 'clothed', 'fashion'],
    AppStrings.utilities: ['electricity', 'recharge', 'jio', 'airtel', 'water', 'bill', 'insurance'],
  };

  static Color getColor(String category) {
    return categoryColors[category] ?? Colors.black;
  }
}
