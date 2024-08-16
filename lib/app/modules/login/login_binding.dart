import 'dart:convert';
import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/local/secure_storage/secure_storage.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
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
  bool isEmail(String email) {
    final bool emailValid = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email);
    return emailValid;
  }

  Future<void> loginApi() async {
    isLoading.value = true;
    var data = {};
    data['email'] = emailController.text.trim();
    data['password'] = passwordController.text.trim();

    try {
      var response = await repository.loginAPI(data);
      isLoading.value = false;
      if (response.success == true) {
        await SecureStorage.writeSecureData(key: AppValues.API_TOKEN, value: response.data?.bearerToken ?? "");
        await SecureStorage.writeSecureData(key: AppValues.USER_DATA, value: jsonEncode(response.data));
        await SecureStorage.writeSecureData(key: AppValues.USER_ID, value: jsonEncode(response.data?.id.toString()));
        await Get.offNamed(RouterName.main);
        update();
      } else {
        showErrorSnackBar(response.message ?? AppValues.DEFAULT_ERROR_MESSAGE);
      }
    } catch (e, s) {
      isLoading.value = false;
      if (e is BaseException) {
        showErrorSnackBar(e.message ?? AppValues.DEFAULT_ERROR_MESSAGE);
      } else {
        showErrorSnackBar(AppValues.DEFAULT_ERROR_MESSAGE);
      }
    }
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
      FocusManager.instance.primaryFocus?.unfocus();
      // loginApi();
      Get.offNamed(RouterName.main);
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
