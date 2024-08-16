import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ForgetPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => ForgetPasswordController(),
    );
  }
}

class ForgetPasswordController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  TextEditingController emailController = TextEditingController();
  bool isEmail(String email) {
    final bool emailValid = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email);
    return emailValid;
  }

  Future<void> forgotPasswordApi() async {
    isLoading.value = true;
    var data = {};
    data["email"] = emailController.text.trim();

    try {
      var response = await repository.forgotPasswordAPI(data);
      isLoading.value = false;
      if (response.success == true) {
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
    } else {
      //success forgotPass api
      FocusManager.instance.primaryFocus?.unfocus();
      forgotPasswordApi();
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}
