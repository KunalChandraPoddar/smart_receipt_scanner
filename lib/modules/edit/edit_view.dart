import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_receipt_scanner/app/constants/app_strings.dart';
import 'package:smart_receipt_scanner/widgets/app_app_bar.dart';
import 'package:smart_receipt_scanner/widgets/app_button.dart';
import 'package:smart_receipt_scanner/widgets/app_text_fields.dart';
import 'edit_controller.dart';

class EditView extends GetView<EditController> {
  const EditView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(title: AppStrings.addReceipt),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AppTextField(
              controller: controller.storeController,
              label: AppStrings.storeName,
            ),
            AppTextField(
              controller: controller.dateController,
              label: AppStrings.date,
            ),
            AppTextField(
              controller: controller.amountController,
              label: AppStrings.totalAmount,
              keyboardType: TextInputType.number,
            ),
            AppTextField(
              controller: controller.gstController,
              label: AppStrings.gst,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 15),

            Obx(
              () => DropdownButtonFormField<String>(
                initialValue: controller.selectedCategory.value,
                items: controller.categories
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) {
                  controller.selectedCategory.value = value!;
                },
                decoration: const InputDecoration(
                  labelText: AppStrings.category,
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: AppButton(
                text: AppStrings.save,
                onPressed: controller.saveReceipt,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
