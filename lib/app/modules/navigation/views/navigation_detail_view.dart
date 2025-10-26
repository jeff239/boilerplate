import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavigationDetailView extends StatelessWidget {
  const NavigationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>?;
    return Scaffold(
      appBar: AppBar(title: const Text('Navigation Detail')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Args: ${args ?? {}}'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Get.back(result: 'detail_ok'),
              child: const Text('Back with result'),
            ),
          ],
        ),
      ),
    );
  }
}
