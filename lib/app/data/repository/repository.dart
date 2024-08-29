// ignore_for_file: depend_on_referenced_packages, prefer_generic_function_type_aliases

import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:dio/dio.dart';
import 'package:document_management_system/app/core/base/base_remote_source.dart';
import 'package:document_management_system/app/core/model/generic_reponse_wrapper.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/local/secure_storage/secure_storage.dart';
import 'package:document_management_system/app/network/dio_provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

class Repository extends BaseRemoteSource {
  Future<GenericReponseWrapper> loginAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> registerAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> verifyOtpAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<dynamic> uploadFileToChat(File file, OnUploadProgressCallback? onUploadProgress, {String? fileName}) async {
    // ignore: unused_local_variable
    var endpoint = "${DioProvider.baseUrl}api/xyz";

    // ignore: unused_local_variable
    var formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(file.path, filename: fileName ?? path.basename(file.path)),
    });

    // try {
    //   var dioCall = dioClient.post(
    //     endpoint,
    //     data: formData,
    //     options: Options(
    //       headers: await getChatHeaders(),
    //     ),
    //     onReceiveProgress: (count, total) {
    //       if (onUploadProgress != null) {
    //         var percent = (count / total * 100).round();
    //
    //         onUploadProgress(count, total, percent);
    //       }
    //     },
    //   );
    //
    //   return callApiWithErrorParser(dioCall).then((response) {
    //     return response.data;
    //   });
    // } catch (e, s) {
    //   if (kDebugMode) {
    //     debugPrint(e);
    //     debugPrint(s);
    //   }
    //   rethrow;
    // }
  }

  Future<GenericReponseWrapper> uploadMultipleWordFiles(List<PlatformFile> files) async {
    var endpoint = "${DioProvider.baseUrl}api/xyz";
    try {
      List<MultipartFile> wordFiles = files.map((file) {
        return MultipartFile.fromFileSync(file.path!, filename: file.name);
      }).toList();

      FormData formData = FormData.fromMap({
        'files': wordFiles, // The key 'files' should match the API's expected field name
      });
      String token = await SecureStorage.readSecureData(AppValues.REFRESH_TOKEN);
      var dioCall = dioClient.post(
        endpoint,
        data: formData,
        options: Options(
          headers: {
            HttpHeaders.acceptHeader: 'application/json',
            'Authorization': "Bearer $token",
          },
        ),
        // onReceiveProgress: (count, total) {
        //   if (onUploadProgress != null) {
        //     var percent = (count / total * 100).round();
        //
        //     onUploadProgress(count, total, percent);
        //   }
        // },
      );

      return callApiWithErrorParser(dioCall).then((response) {
        return response.data;
      });
    } catch (e, s) {
      if (kDebugMode) {
        debugPrint(e.toString());
        debugPrint(s.toString());
      }
      rethrow;
    }
  }

  Future<GenericReponseWrapper> changePasswordAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> editProfileAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> forgotPasswordAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> getFavoriteAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> getMyUploadsAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> getNotificationAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> getPrivacyPolicyAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> getUserByIdAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> getAllProjectsAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> getProjectByIdAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> getSharedWithMeAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> getTrashListAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> addToFavoriteAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> removeFromFavoriteAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> callUploadFileAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> editFileAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }

  Future<GenericReponseWrapper> deleteFileAPI(Map data) {
    var endpoint = "${DioProvider.baseUrl}api/login";
    var dioCall = dioClient.post(endpoint, data: Map<String, dynamic>.from(data));

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        debugPrint("*********************");
        return GenericReponseWrapper.fromJson(response.data);
      });
    } catch (e) {
      debugPrint("<<<<<<<<<<<<<<<<<<<<<<<<<");
      rethrow;
    }
  }
}

typedef void OnUploadProgressCallback(int sentBytes, int totalBytes, int percent);
