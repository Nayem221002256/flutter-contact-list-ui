import 'package:get/get.dart';

import '../controllers/nayem1_controller.dart';

class Nayem1Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Nayem1Controller>(
      () => Nayem1Controller(),
    );
  }
}
