import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/i18n_controller.dart';

class I18nView extends GetView<I18nController> {
  const I18nView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('i18n'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('choose_module'.tr),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: controller.switchToEnglish,
              child: Text('switch_to_en'.tr),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: controller.switchToFrench,
              child: Text('switch_to_fr'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
