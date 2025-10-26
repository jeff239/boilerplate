import 'package:get/get.dart';
import '../../../services/sample_service.dart';

class DiController extends GetxController {
  late final SampleService service;
  final lastResult = ''.obs;

  @override
  void onInit() {
    service = Get.find<SampleService>();
    super.onInit();
  }

  void callService() {
    lastResult.value = service.doWork();
  }
}
