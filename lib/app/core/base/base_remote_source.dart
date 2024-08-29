
import 'package:dio/dio.dart';
import 'package:document_management_system/app/core/model/generic_reponse_wrapper.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
import 'package:flutter/foundation.dart';

import '/app/network/dio_provider.dart';
import '/flavors/build_config.dart';

abstract class BaseRemoteSource {
  Dio get dioClient => DioProvider.dioWithHeaderToken;

  final logger = BuildConfig.instance.config.logger;

  Future<Response<T>> callApiWithErrorParser<T>(Future<Response<T>> api) async {
    try {
      Response<T> response = await api;
      return response;
    } on DioException catch (dioError, s) {
      if (kDebugMode) {
        debugPrint("111 ${dioError.message}");
        debugPrint("111 ${dioError.stackTrace}");
        debugPrint(s.toString());
      }
      try {
        var res = GenericReponseWrapper.fromJson(dioError.response?.data);
        throw BaseException(message: res.message ?? AppValues.DEFAULT_ERROR_MESSAGE);
      } catch (error, s) {
        // ignore: avoid_print
        debugPrint("222");
        // ignore: avoid_print
        debugPrint(s.toString());
        if (error is BaseException) {
          rethrow;
        } else {
          throw BaseException(message: AppValues.DEFAULT_ERROR_MESSAGE);
        }
      }
    // ignore: unused_catch_stack
    } catch (error, s) {
      throw BaseException(message: AppValues.DEFAULT_ERROR_MESSAGE);
    }
  }

// Future<Response<T>> callApiWithErrorParser<T>(Future<Response<T>> api) async {
//   try {
//     Response<T> response = await api;
//
//     if (response.statusCode != HttpStatus.ok || (response.data as Map<String, dynamic>)['statusCode'] != HttpStatus.ok) {
//       // TODO
//     }
//
//     return response;
//   } on DioError catch (dioError, s) {
//     Exception exception = handleDioError(dioError);
//     debugPrint('<>>>>>>>>>>>>><<<<<<<<<<<<<<<$s');
//     logger.e("Throwing error from repository: >>>>>>> $exception : ${(exception as BaseException).message}");
//     throw exception;
//   } catch (error) {
//     logger.e("Generic error: >>>>>>> $error");
//
//     if (error is BaseException) {
//       rethrow;
//     }
//
//     throw handleError("$error");
//   }
// }
}
