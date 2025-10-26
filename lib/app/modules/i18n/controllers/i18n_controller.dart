import 'dart:ui';

import 'package:get/get.dart';

class I18nController extends GetxController {
  void switchToEnglish() {
    Get.updateLocale(const Locale('en', 'US'));
  }

  void switchToFrench() {
    Get.updateLocale(const Locale('fr', 'FR'));
  }
}
