import 'package:get/get.dart';

import '../controllers/nayem2_controller.dart';

class Nayem2Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Nayem2Controller>(
      () => Nayem2Controller(),
    );
  }
}
