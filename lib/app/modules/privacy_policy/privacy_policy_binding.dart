import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
import 'package:get/get.dart';

class PrivacyPolicyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => PrivacyPolicyController(),
    );
  }
}

class PrivacyPolicyController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> privacyPolicyApi() async {
    isLoading.value = true;
    var data = {};
    data['user_id'] = "";

    try {
      var response = await repository.getPrivacyPolicyAPI(data);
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
}
