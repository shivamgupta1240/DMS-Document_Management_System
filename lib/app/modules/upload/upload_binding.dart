import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/utils/permissions.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UploadBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => UploadController(),
    );
  }
}

class UploadController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  TextEditingController fileNameController = TextEditingController();
  TextEditingController projectNameController = TextEditingController();
  TextEditingController searchTagsController = TextEditingController();
  FocusNode fileNameFocusNode = FocusNode();
  FocusNode projectNameFocusNode = FocusNode();
  FocusNode searchTagsFocusNode = FocusNode();
  // bool isFileNameSelected = false;
  // bool isProjectNameSelected = false;
  // bool isSearchTagsSelected = false;
  List<String> allTags = ["Tag 1", "Tag 2", "Tag 3", "Tag 4", "Tag 5", "Tag 6", "Tag 7", "Tag 8", "Tag 9", "Tag 10"]; // Fetch this from API
  List<String> suggestions = [];
  List<String> selectedTags = [];
  var fileTypeName;

  @override
  void onInit() {
    super.onInit();
    getData();
  }

  getData() {
    fileTypeName = Get.arguments[0];
    update();
  }

  Future<void> uploadApi() async {
    isLoading.value = true;
    var data = {};
    data['user_id'] = "";

    try {
      var response = await repository.callUploadFileAPI(data);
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

  selectFileFromDevice() {
    if (fileTypeName == "Image") {
      uploadMultipleImages();
    } else if (fileTypeName == "Video") {
      uploadMultipleVideos();
    } else if (fileTypeName == "Pdf") {
      uploadMultiplePdfs();
    } else if (fileTypeName == "Audio") {
      uploadMultipleAudios();
    } else if (fileTypeName == "Word") {
      uploadMultipleWords();
    } else if (fileTypeName == "Excel") {
      uploadMultipleExcels();
    }
  }

  Future<FilePickerResult?> pickMultipleImageFiles() async {
    return await FilePicker.platform.pickFiles(
      type: FileType.image, // Allow only image files
      allowMultiple: true, // Enable multiple file selection
    );
  }

  void uploadMultipleImages() async {
    bool isGranted = await AppPermission.checkPhotoPermissionStatus();
    if (isGranted) {
      FilePickerResult? result = await pickMultipleImageFiles();
      if (result != null && result.files.isNotEmpty) {
        // API method
        // await uploadMultipleImageFiles(result.files);
      } else {
        debugPrint('No files selected.');
      }
    } else {
      debugPrint('Permission denied.');
    }
  }

  Future<FilePickerResult?> pickMultipleVideoFiles() async {
    return await FilePicker.platform.pickFiles(
      type: FileType.video, // Allow only video files
      allowMultiple: true, // Enable multiple file selection
    );
  }

  void uploadMultipleVideos() async {
    bool isGranted = await AppPermission.checkVideoPermissionStatus();
    if (isGranted) {
      FilePickerResult? result = await pickMultipleVideoFiles();
      if (result != null && result.files.isNotEmpty) {
        // API method
        // await uploadMultipleVideoFiles(result.files);
      } else {
        debugPrint('No files selected.');
      }
    } else {
      debugPrint('Permission denied.');
    }
  }

  Future<FilePickerResult?> pickMultipleAudioFiles() async {
    return await FilePicker.platform.pickFiles(
      type: FileType.audio, // Allow only audio files
      allowMultiple: true, // Enable multiple file selection
    );
  }

  void uploadMultipleAudios() async {
    bool isGranted = await AppPermission.checkAudioPermissionStatus();
    if (isGranted) {
      FilePickerResult? result = await pickMultipleAudioFiles();
      if (result != null && result.files.isNotEmpty) {
        // API method
        // await uploadMultipleAudioFiles(result.files);
      } else {
        print('No files selected.');
      }
    } else {
      print('Permission denied.');
    }
  }

  Future<FilePickerResult?> pickMultipleExcelFiles() async {
    return await FilePicker.platform.pickFiles(
      type: FileType.custom, // Allow custom file types
      allowedExtensions: ['xls', 'xlsx'], // Restrict to Excel file extensions
      allowMultiple: true, // Enable multiple file selection
    );
  }

  void uploadMultipleExcels() async {
    bool isGranted = await AppPermission.checkStoragePermissionStatus();
    if (isGranted) {
      FilePickerResult? result = await pickMultipleExcelFiles();
      if (result != null && result.files.isNotEmpty) {
        // API method
        // await uploadMultipleExcelFiles(result.files);
      } else {
        debugPrint('No files selected.');
      }
    } else {
      debugPrint('Permission denied.');
    }
  }

  Future<FilePickerResult?> pickMultipleWordFiles() async {
    return await FilePicker.platform.pickFiles(
      type: FileType.custom, // Allow custom file types
      allowedExtensions: ['doc', 'docx'], // Restrict to Word file extensions
      allowMultiple: true, // Enable multiple file selection
    );
  }

  void uploadMultipleWords() async {
    bool isGranted = await AppPermission.checkStoragePermissionStatus();
    if (isGranted) {
      FilePickerResult? result = await pickMultipleWordFiles();
      if (result != null && result.files.isNotEmpty) {
        // API method
        // await uploadMultipleWordFiles(result.files);
      } else {
        debugPrint('No files selected.');
      }
    } else {
      debugPrint('Permission denied.');
    }
  }

  Future<FilePickerResult?> pickMultiplePdfFiles() async {
    return await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      allowMultiple: true, // Enable multiple file selection
    );
  }

  void uploadMultiplePdfs() async {
    bool isGranted = await AppPermission.checkStoragePermissionStatus();
    if (isGranted) {
      FilePickerResult? result = await pickMultiplePdfFiles();
      if (result != null && result.files.isNotEmpty) {
        // API method
        // await uploadMultiplePdfFiles(result.files);
      } else {
        debugPrint('No files selected.');
      }
    } else {
      debugPrint('Permission denied.');
    }
  }

  Future<void> uploadMultiplePdfFiles(List<PlatformFile> files) async {
    isLoading.value = true;
    var data = {};
    // showLoading();
    data['type'] = 'Student';

    try {
      var response = await repository.uploadMultipleWordFiles(files);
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
    if (fileNameController.text.trim().isEmpty) {
      showErrorSnackBar("Please Enter File Name");
    } else if (projectNameController.text.trim().isEmpty) {
      showErrorSnackBar("Please Enter Project Name");
    } else {
      // upload API
    }
  }

  @override
  void dispose() {
    fileNameController.dispose();
    fileNameFocusNode.dispose();
    projectNameController.dispose();
    projectNameFocusNode.dispose();
    searchTagsController.dispose();
    searchTagsFocusNode.dispose();
    super.dispose();
  }

// void _setFileListFromFile(XFile? value) {
//   _mediaFileList = (value == null ? null : <XFile>[value])!;
//   update();
// }
//
// Future<void> onImageButtonPressed({
//   required BuildContext context,
//   bool isMultiImage = false,
// }) async {
//   _mediaFileList = [];
//   update();
//   if (context.mounted) {
//     if (isMultiImage) {
//       try {
//         final List<XFile> pickedFileList = await imagePicker.pickMultiImage();
//         _mediaFileList = pickedFileList;
//         update();
//       } catch (e) {
//         _pickImageError = e;
//         update();
//       }
//     } else {
//       try {
//         final XFile? pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);
//         _setFileListFromFile(pickedFile);
//         // if (pickedFile != null) {
//         //   File imageFile = File(pickedFile.path);
//         // }
//         update();
//       } catch (e) {
//         _pickImageError = e;
//         update();
//       }
//     }
//   }
//   debugPrint("_mediaFileList${_mediaFileList}");
// }
//
// void uploadImage(context) async {
//   bool isGranted = await AppPermission.checkPhotoPermissionStatus();
//   if (isGranted) {
//     await onImageButtonPressed(context: context, isMultiImage: true);
//
//     if (_mediaFileList.isNotEmpty) {
//       // API method
//     } else {
//       debugPrint('No file selected.');
//     }
//   } else {
//     debugPrint('Permission denied.');
//   }
// }
//
// Future<void> onVideoButtonPressed({
//   required BuildContext context,
// }) async {
//   _mediaFileList = [];
//   update();
//   if (context.mounted) {
//     try {
//       final XFile? pickedFile = await imagePicker.pickVideo(source: ImageSource.gallery);
//       _setFileListFromFile(pickedFile);
//       update();
//     } catch (e) {
//       _pickImageError = e;
//       update();
//     }
//   }
//   debugPrint("_mediaFileList${_mediaFileList}");
// }
//
// void uploadVideo(context) async {
//   bool isGranted = await AppPermission.checkVideoPermissionStatus();
//   if (isGranted) {
//     await onVideoButtonPressed(context: context);
//     if (_mediaFileList.isNotEmpty) {
//       // API method
//     } else {
//       debugPrint('No file selected.');
//     }
//   } else {
//     debugPrint('Permission denied.');
//   }
// }
//
// Future<void> onAudioButtonPressed({
//   required BuildContext context,
//   bool isMultiImage = false,
// }) async {}
}
