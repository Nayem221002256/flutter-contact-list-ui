import 'package:get/get.dart';
import 'package:untitled1/app/modules/nayem1/views/nayem1_view.dart';

class SplashController extends GetxController {
  //TODO: Implement SplashController

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    _navigateToHome();
  }

  void _navigateToHome() {
    Future.delayed(const Duration(seconds: 3), () {
      Get.off(() => const Nayem1View());
    });
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
