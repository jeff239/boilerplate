import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/storage_controller.dart';

class StorageView extends GetView<StorageController> {
  const StorageView({super.key});

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text('storage'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: textController,
              decoration: InputDecoration(hintText: 'enter_value'.tr),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => controller.save(textController.text),
              child: Text('save'.tr),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: controller.read,
              child: Text('read'.tr),
            ),
            const SizedBox(height: 16),
            Obx(() => Text('Value: ${controller.value.value}')),
          ],
        ),
      ),
    );
  }
}
