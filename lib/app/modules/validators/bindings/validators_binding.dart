import 'package:get/get.dart';
import '../controllers/validators_controller.dart';

class ValidatorsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ValidatorsController>(() => ValidatorsController());
  }
}
