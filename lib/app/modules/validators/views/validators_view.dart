import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/validators_controller.dart';

class ValidatorsView extends GetView<ValidatorsController> {
  const ValidatorsView({super.key});

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text('validators'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: textController,
              decoration: InputDecoration(
                labelText: 'email'.tr,
              ),
              onChanged: controller.setEmail,
            ),
            const SizedBox(height: 8),
            Obx(() => controller.error.value == null
                ? const SizedBox.shrink()
                : Text(
                    controller.error.value!,
                    style: const TextStyle(color: Colors.red),
                  )),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: controller.validate,
              child: Text('validate'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
