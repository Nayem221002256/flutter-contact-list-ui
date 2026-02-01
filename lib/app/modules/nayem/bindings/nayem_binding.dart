import 'package:get/get.dart';

import '../controllers/nayem_controller.dart';

class NayemBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NayemController>(
      () => NayemController(),
    );
  }
}
