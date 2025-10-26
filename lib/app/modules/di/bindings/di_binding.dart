import 'package:get/get.dart';
import '../../../services/sample_service.dart';
import '../controllers/di_controller.dart';

class DiBinding extends Bindings {
  @override
  void dependencies() {
    // Register a service globally (singleton)
    Get.put<SampleService>(SampleService(), permanent: true);
    // Register controller
    Get.lazyPut<DiController>(() => DiController());
  }
}
