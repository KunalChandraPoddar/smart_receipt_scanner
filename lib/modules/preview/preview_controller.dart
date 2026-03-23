import 'dart:io';
import 'package:get/get.dart';

class PreviewController extends GetxController {
  File? image;

  @override
  void onInit() {
    super.onInit();
    image = Get.arguments;
  }
}