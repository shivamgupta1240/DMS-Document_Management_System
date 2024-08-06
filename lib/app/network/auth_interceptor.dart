import 'dart:io';
import 'package:dio/dio.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/local/secure_storage/secure_storage.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class AuthorizationInterceptor extends QueuedInterceptorsWrapper {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final String? token = await getApiToken();
    final String? langCode = await getLanguage();
    options.headers.addAll(
      <String, String>{'content-type': 'application/json'},
    );
    options.headers.addAll(
      <String, String>{'Accept-Language': langCode ?? 'en'},
    );

    if (token != null) {
      options.headers.addAll(
        <String, String>{
          'Authorization': await getApiToken(),
        },
      );
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {

    if (err.response?.statusCode == 401) {
      await SecureStorage.deleteAll();
      Get.offAllNamed(RouterName.login);
    }

    // if (err.response?.statusCode == 401) {
    //   try {
    //     await extendTokenTime();
    //     final RequestOptions requestOptions = err.response!.requestOptions;
    //     requestOptions.headers['Authorization'] = await getApiToken();
    //     final options = Options(
    //       method: requestOptions.method,
    //       headers: requestOptions.headers,
    //     );
    //     final Dio dioRefresh = Dio(
    //       BaseOptions(
    //         baseUrl: requestOptions.baseUrl,
    //         headers: <String, String>{
    //           'accept': 'application/json',
    //           // 'Authorization': await getApiToken(),
    //         },
    //         connectTimeout: const Duration(minutes: 5),
    //         receiveTimeout: const Duration(minutes: 5),
    //       ),
    //     );
    //     final _prettyDioLogger = PrettyDioLogger(
    //         requestHeader: true, requestBody: true, responseBody: kDebugMode, responseHeader: false, error: true, compact: true, maxWidth: 190);
    //     //Need to inject our custom API Interceptor
    //     //Because of the temp instance of Dio
    //     dioRefresh.interceptors.add(_prettyDioLogger);
    //     final response = await dioRefresh.request<dynamic>(
    //       requestOptions.path,
    //       data: requestOptions.data,
    //       queryParameters: requestOptions.queryParameters,
    //       options: options,
    //     );
    //     return handler.resolve(response);
    //   } on DioException {
    //     if (err.response?.statusCode == 401) {
    //       await SecureStorage.deleteAll();
    //       Get.offAllNamed(RouterName.startTrip);
    //     }
    //   }
    // }
    handler.next(err);
  }

  // Future<bool> extendTokenTime() async {
  //   try {
  //     final String jwt = await SecureStorage.readSecureData(AppValues.REFRESH_TOKEN) ?? "";
  //
  //     final dioRefresh = Dio(
  //       BaseOptions(
  //         baseUrl: DioProvider.baseUrl,
  //         headers: <String, String>{
  //           HttpHeaders.acceptHeader: 'application/json',
  //           'Authorization': 'Bearer $jwt',
  //         },
  //         connectTimeout: const Duration(minutes: 5),
  //         receiveTimeout: const Duration(minutes: 5),
  //       ),
  //     );
  //     final _prettyDioLogger = PrettyDioLogger(
  //         requestHeader: true, requestBody: true, responseBody: kDebugMode, responseHeader: false, error: true, compact: true, maxWidth: 190);
  //     //Need to inject our custom API Interceptor
  //     //Because of the temp instance of Dio
  //     dioRefresh.interceptors.add(_prettyDioLogger);
  //
  //     var data = {"session_token": jwt};
  //     var endpoint = "${DioProvider.baseUrl}api/auth/member/refresh";
  //     var response = await dioRefresh.get(endpoint, data: Map<String, dynamic>.from(data));
  //     if (response.statusCode == HttpStatus.ok) {
  //       if (response.data['status'] == true) {
  //         await SecureStorage.writeSecureData(key: AppValues.REFRESH_TOKEN, value: response.data['data']['refreshToken'] ?? "");
  //         await SecureStorage.writeSecureData(key: AppValues.API_TOKEN, value: response.data['data']['accessToken'] ?? "");
  //         return true;
  //       }
  //     }
  //   } catch (e, s) {
  //     print(e);
  //     print(s);
  //   }
  //
  //   return false;
  // }

  getApiToken() async {
    final String token = await SecureStorage.readSecureData(AppValues.API_TOKEN) ?? "";
    if (token != null) {
      return "Bearer $token";
    }
  }

  getLanguage() async {
    return await SecureStorage.readSecureData(AppValues.APP_LANGUAGE_KEY, defaultValue: "en");
  }
}
