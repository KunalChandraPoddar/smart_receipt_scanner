import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:smart_receipt_scanner/modules/controllers/theme_controller.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const AppAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return AppBar(
      title: Text(title),
      centerTitle: true,
      actions: [
        Obx(() => IconButton(
              icon: Icon(
                themeController.isDark.value
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
              onPressed: themeController.toggleTheme,
            )),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}