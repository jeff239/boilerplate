import 'package:get/get.dart';
import 'package:flutter/material.dart';

class UiFeedbackController extends GetxController {
  void showSnackbar() {
    Get.snackbar('Snackbar', 'This is a GetX snackbar', snackPosition: SnackPosition.BOTTOM);
  }

  void showDialogBox() {
    Get.defaultDialog(
      title: 'Dialog',
      middleText: 'This dialog uses GetX without context.',
      textConfirm: 'OK',
      onConfirm: Get.back,
    );
  }

  void showBottomSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Bottom Sheet'),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: Get.back, child: const Text('Close')),
          ],
        ),
      ),
      enableDrag: true,
    );
  }
}
