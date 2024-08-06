import 'package:document_management_system/app/modules/forget_password/forget_password_binding.dart';
import 'package:document_management_system/app/modules/forget_password/forget_password_screen.dart';
import 'package:document_management_system/app/modules/intro/intro_binding.dart';
import 'package:document_management_system/app/modules/intro/intro_screen.dart';
import 'package:document_management_system/app/modules/login/login_binding.dart';
import 'package:document_management_system/app/modules/login/login_screen.dart';
import 'package:document_management_system/app/modules/register/register_binding.dart';
import 'package:document_management_system/app/modules/register/register_screen.dart';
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
    GetPage(
      name: RouterName.intro,
      page: () => IntroScreen(),
      binding: IntroBinding(),
    ),
    GetPage(
      name: RouterName.login,
      page: () => LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: RouterName.register,
      page: () => RegisterScreen(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: RouterName.forgetPassword,
      page: () => ForgetPasswordScreen(),
      binding: ForgetPasswordBinding(),
    ),
  ];
}
