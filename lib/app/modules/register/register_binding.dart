import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => RegisterController(),
    );
  }
}

class RegisterController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool isPasswordVisible = true;
  bool isConfirmPasswordVisible = true;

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
    } else if (phoneController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter phone");
    } else if (passwordController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter password");
    } else if (confirmPasswordController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter confirm password");
    } else if (passwordController.text.trim() != confirmPasswordController.text.trim()) {
      showErrorSnackBar("Password and confirm password should be same");
    } else {
      //success register api
      FocusManager.instance.primaryFocus?.unfocus();
      Get.toNamed(RouterName.verifyOtp);
    }
  }
}
