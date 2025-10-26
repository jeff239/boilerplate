import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/di_controller.dart';

class DiView extends GetView<DiController> {
  const DiView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('di'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: controller.callService,
              child: const Text('Call SampleService.doWork()'),
            ),
            const SizedBox(height: 12),
            Obx(() => Text('Result: ${controller.lastResult.value}')),
          ],
        ),
      ),
    );
  }
}
