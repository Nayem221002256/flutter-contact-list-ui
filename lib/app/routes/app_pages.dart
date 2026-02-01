import 'package:get/get.dart';

import '../modules/Home/bindings/home_binding.dart';
import '../modules/Home/views/home_view.dart';
import '../modules/Splash/bindings/splash_binding.dart';
import '../modules/Splash/views/splash_view.dart';
import '../modules/nayem/bindings/nayem_binding.dart';
import '../modules/nayem/views/nayem_view.dart';
import '../modules/nayem1/bindings/nayem1_binding.dart';
import '../modules/nayem1/views/nayem1_view.dart';
import '../modules/nayem2/bindings/nayem2_binding.dart';
import '../modules/nayem2/views/nayem2_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.NAYEM,
      page: () => const NayemView(),
      binding: NayemBinding(),
    ),
    GetPage(
      name: _Paths.NAYEM1,
      page: () => const Nayem1View(),
      binding: Nayem1Binding(),
    ),
    GetPage(
      name: _Paths.NAYEM2,
      page: () => const Nayem2View(),
      binding: Nayem2Binding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
  ];
}
