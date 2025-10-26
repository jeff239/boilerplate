import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/ui_feedback_controller.dart';

class UiFeedbackView extends GetView<UiFeedbackController> {
  const UiFeedbackView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ui_feedback'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: controller.showSnackbar,
              child: Text('show_snackbar'.tr),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: controller.showDialogBox,
              child: Text('show_dialog'.tr),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: controller.showBottomSheet,
              child: Text('show_bottomsheet'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
