import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageController extends GetxController {
  final box = GetStorage();
  final key = 'demoValue';

  final value = ''.obs;

  void save(String input) {
    box.write(key, input);
    value.value = input;
  }

  void read() {
    value.value = box.read<String>(key) ?? '';
  }
}
