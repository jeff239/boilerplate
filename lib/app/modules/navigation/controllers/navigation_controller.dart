import 'package:get/get.dart';

class NavigationController extends GetxController {
  final lastRoute = ''.obs;

  void goToDetail() {
    Get.toNamed('/navigation/detail', arguments: {'id': 42, 'from': 'navigation'});
    lastRoute.value = '/navigation/detail';
  }

  void goBack() {
    Get.back<dynamic>(result: 'from detail');
  }

  void goHomeClear() {
    Get.offAllNamed('/');
  }
}
