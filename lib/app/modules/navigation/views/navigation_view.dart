import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/navigation_controller.dart';

class NavigationView extends GetView<NavigationController> {
  const NavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navigation')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: controller.goToDetail,
              child: Text('go_to_detail'.tr),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: controller.goHomeClear,
              child: const Text('OffAll to Home'),
            ),
            const SizedBox(height: 16),
            Obx(() => Text('Last route: ${controller.lastRoute.value}')),
          ],
        ),
      ),
    );
  }
}
