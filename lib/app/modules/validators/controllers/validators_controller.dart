import 'package:get/get.dart';

class ValidatorsController extends GetxController {
  final email = ''.obs;
  final error = RxnString();

  void setEmail(String v) {
    email.value = v;
  }

  void validate() {
    if (!GetUtils.isEmail(email.value)) {
      error.value = 'invalid_email'.tr;
    } else {
      error.value = null;
      Get.snackbar('OK', 'Valid');
    }
  }
}
