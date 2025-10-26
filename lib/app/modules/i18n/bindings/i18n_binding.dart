import 'package:get/get.dart';
import '../controllers/i18n_controller.dart';

class I18nBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<I18nController>(() => I18nController());
  }
}
