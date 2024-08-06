import 'package:document_management_system/app/modules/splash/splash_screen.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:get/get.dart';

class AppPages {
  AppPages._();

  static const INITIAL = RouterName.splash;

  static final routes = [
    GetPage(
      name: RouterName.splash,
      page: () => const SplashScreen(),
    ),
    // GetPage(
    //   name: RouterName.login,
    //   page: () => LoginScreen(),
    //   binding: LoginBinding(),
    // ),
  ];
}
