import 'package:get/get.dart';
import '../controllers/ui_feedback_controller.dart';

class UiFeedbackBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UiFeedbackController>(() => UiFeedbackController());
  }
}
