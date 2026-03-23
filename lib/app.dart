import 'package:flutter/material.dart';
import 'package:smart_receipt_scanner/app/bindings/initial_binding.dart';
import 'package:smart_receipt_scanner/app/routes/app_pages.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      initialBinding: InitialBinding(),
      initialRoute: AppRoutes.home,
      getPages: AppPages.routes,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      defaultTransition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 400),
    );
  }
}
