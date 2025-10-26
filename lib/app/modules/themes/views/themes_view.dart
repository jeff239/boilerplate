import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/themes_controller.dart';

class ThemesView extends GetView<ThemesController> {
  const ThemesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('themes'.tr)),
      body: Center(
        child: ElevatedButton(
          onPressed: controller.toggleTheme,
          child: Text('toggle_theme'.tr),
        ),
      ),
    );
  }
}
