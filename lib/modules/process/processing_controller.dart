import 'dart:io';
import 'package:get/get.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/app/routes/app_routes.dart';
import 'package:smart_receipt_scanner/modules/edit/edit_controller.dart';

class ProcessingController extends GetxController {
  File? image;

  RxString extractedText = "".obs;
  RxBool isLoading = true.obs;

  final textRecognizer = TextRecognizer();

  @override
  void onInit() {
    super.onInit();
    image = Get.arguments;
    processImage();
  }

  void goToEdit() {
    Get.delete<EditController>();
    Get.toNamed(AppRoutes.edit, arguments: extractedText.value);
  }

  Future<void> processImage() async {
    try {
      final inputImage = InputImage.fromFile(image!);

      final RecognizedText recognizedText =
          await textRecognizer.processImage(inputImage);

      extractedText.value = recognizedText.text;
    } catch (e) {
      extractedText.value = AppStrings.errorWhileExtracting;
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    textRecognizer.close();
    super.onClose();
  }
}