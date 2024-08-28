import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
import 'package:get/get.dart';

class MyUploadsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => MyUploadsController(),
    );
  }
}

class MyUploadsController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  List<String> fileList = ["All", "Images", "Word", "Excel", "PDF", "Video", "Audio"];
  String selectedFile = "All";

  @override
  // ignore: unnecessary_overrides
  void onInit() {
    super.onInit();
  }

  Future<void> myUploadsApi() async {
    isLoading.value = true;
    var data = {};
    data['user_id'] = "";

    try {
      var response = await repository.getMyUploadsAPI(data);
      isLoading.value = false;
      if (response.success == true) {
        update();
      } else {
        showErrorSnackBar(response.message ?? AppValues.DEFAULT_ERROR_MESSAGE);
      }
    // ignore: unused_catch_stack
    } catch (e, s) {
      isLoading.value = false;
      if (e is BaseException) {
        showErrorSnackBar(e.message);
      } else {
        showErrorSnackBar(AppValues.DEFAULT_ERROR_MESSAGE);
      }
    }
  }
}
