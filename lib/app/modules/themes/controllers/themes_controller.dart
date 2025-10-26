import 'package:get/get.dart';
import '../../../services/theme_service.dart';

class ThemesController extends GetxController {
  final themeService = ThemeService();

  void toggleTheme() {
    themeService.switchTheme();
  }
}
