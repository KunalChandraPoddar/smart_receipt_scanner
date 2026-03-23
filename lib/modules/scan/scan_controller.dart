import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';
import 'package:flutter/widgets.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';

class ScanController extends GetxController with WidgetsBindingObserver {
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && isFromSettings) {
      isFromSettings = false;
      _checkPermissionAfterSettings();
    }
  }

  bool isFromSettings = false;
  final ImagePicker _picker = ImagePicker();

  Rx<File?> selectedImage = Rx<File?>(null);

  Future<void> captureImage() async {
    var status = await Permission.camera.status;

    if (status.isGranted) {
      _openCamera();
    }
    else if (status.isDenied) {
      var result = await Permission.camera.request();

      if (result.isGranted) {
        _openCamera();
      } else {
        Get.snackbar(AppStrings.permissionDenied, AppStrings.cameraPermissionRequired);
      }
    }
    else if (status.isPermanentlyDenied) {
      Get.defaultDialog(
        title: AppStrings.permissionDenied,
        middleText:
            AppStrings.cameraPermissionPermanentlyDenied,
        textConfirm: AppStrings.openSettings,
        textCancel: AppStrings.cancel,
        onConfirm: () {
          isFromSettings = true;
          openAppSettings();
          Get.back();
        },
      );
    }
  }

  Future<void> pickFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      final file = File(image.path);
      selectedImage.value = file;

      Get.toNamed(AppRoutes.preview, arguments: file);
    }
  }

  Future<void> _openCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      final file = File(image.path);
      selectedImage.value = file;

      Get.toNamed(AppRoutes.preview, arguments: file);
    }
  }

  Future<void> _checkPermissionAfterSettings() async {
    var status = await Permission.camera.status;

    if (status.isGranted) {
      _openCamera();
    }
  }
}