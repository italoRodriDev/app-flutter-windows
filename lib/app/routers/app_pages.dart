import 'package:get/get.dart';
import 'package:painel_windows_flutter/app/modules/splash/view/splash.dart';
import 'package:painel_windows_flutter/app/routers/app_routers.dart';

const animation = Transition.circularReveal;
const timeAnimation = 300;

class AppPages {
  static final routes = [
    GetPage(
      name: RoutesApp.SPLASH,
      page: () => SplashScreen(),
      transition: animation,
      transitionDuration: const Duration(milliseconds: timeAnimation),
    ),
  ];
}
