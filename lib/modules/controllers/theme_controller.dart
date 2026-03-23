import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ThemeController extends GetxController {
  var isDark = (Get.isPlatformDarkMode).obs;

  void toggleTheme() {
    isDark.value = !isDark.value;
    Get.changeThemeMode(
      isDark.value ? ThemeMode.dark : ThemeMode.light,
    );
  }
}
