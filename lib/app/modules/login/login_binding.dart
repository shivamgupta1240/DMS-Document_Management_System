import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => LoginController(),
    );
  }
}

class LoginController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = true;
  bool rememberMe = false;

  @override
  void onInit() {
    super.onInit();
  }

  bool isEmail(String email) {
    final bool emailValid = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email);
    return emailValid;
  }

  checkValidation() {
    if (emailController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter Email ID");
    } else if (isEmail(emailController.text.trim()) == false) {
      showErrorSnackBar("Please enter valid Email ID");
    } else if (passwordController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter password");
    } else {
      //success login api
      // isLoading.value = true;
      // update();
      FocusManager.instance.primaryFocus?.unfocus();
      Get.offNamed(RouterName.main);
      // isLoading.value = false;
      // update();
    }
  }
}
