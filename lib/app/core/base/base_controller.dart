import 'dart:async';

import 'package:document_management_system/app/network/exceptions/api_exception.dart';
import 'package:document_management_system/app/network/exceptions/app_exception.dart';
import 'package:document_management_system/app/network/exceptions/json_format_exception.dart';
import 'package:document_management_system/app/network/exceptions/network_exception.dart';
import 'package:document_management_system/app/network/exceptions/not_found_exception.dart';
import 'package:document_management_system/app/network/exceptions/service_unavailable_exception.dart';
import 'package:document_management_system/app/network/exceptions/unauthorize_exception.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

import '/app/core/model/page_state.dart';
import '/flavors/build_config.dart';

abstract class BaseController extends GetxController {
  final Logger logger = BuildConfig.instance.config.logger;

  final logoutController = false.obs;

  //Reload the page
  final _refreshController = false.obs;

  refreshPage(bool refresh) => _refreshController(refresh);

  //Controls page state
  final _pageSateController = PageState.DEFAULT.obs;

  PageState get pageState => _pageSateController.value;

  updatePageState(PageState state) => _pageSateController(state);

  resetPageState() => _pageSateController(PageState.DEFAULT);

  showLoading() => updatePageState(PageState.LOADING);

  hideLoading() => resetPageState();

  final _messageController = ''.obs;

  String get message => _messageController.value;

  showMessage(String msg) => _messageController(msg);

  final _errorMessageController = ''.obs;

  String get errorMessage => _errorMessageController.value;

  showErrorMessage(String msg) {
    _errorMessageController(msg);
  }

  void showSuccessSnackBar(String message, {int? duration}) {
    showSnackBar(message, "success", duration: duration);
  }

  void showErrorSnackBar(String message, {int? duration}) {
    showSnackBar(message, "error", duration: duration);
  }

  void closeSnackBar() {
    if (Get.isSnackbarOpen) Get.back<void>();
  }

  IconData renderIcon(String type) {
    if (type == "success") {
      return CupertinoIcons.check_mark_circled_solid;
    }

    return CupertinoIcons.info_circle_fill;
  }

  bool isEmail(String email) {
    final bool emailValid = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email);
    return emailValid;
  }

  void showSnackBar(String message, String type, {int? duration}) {
    closeSnackBar();
    Get.showSnackbar(
      GetSnackBar(
        margin: const EdgeInsets.only(
          left: 16,
          right: 16,
          top: 8,
        ),
        maxWidth: 700,
        borderRadius: 8,
        padding: const EdgeInsets.all(16),
        snackStyle: SnackStyle.FLOATING,
        snackPosition: SnackPosition.TOP,
        borderWidth: 0,
        messageText: Text(
          message,
          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        icon: Icon(
          renderIcon(type),
          color: Colors.white,
          size: 20,
        ),
        mainButton: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 0,
              horizontal: 8,
            ),
            child: InkWell(
              onTap: closeSnackBar,
              child: const Text(
                "Dismiss",
                style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
              ),
            )),
        shouldIconPulse: false,
        backgroundColor: type == "success" ? Colors.lightGreen.shade600 : Colors.red.shade400,
        barBlur: 24,
        dismissDirection: DismissDirection.horizontal,
        duration: Duration(seconds: duration ?? 3),
      ),
    );
  }

  final _successMessageController = ''.obs;

  String get successMessage => _messageController.value;

  showSuccessMessage(String msg) => _successMessageController(msg);

  // ignore: long-parameter-list
  dynamic callDataService<T>(
    Future<T> future, {
    Function(Exception exception)? onError,
    Function(T response)? onSuccess,
    Function? onStart,
    Function? onComplete,
  }) async {
    // ignore: no_leading_underscores_for_local_identifiers
    Exception? _exception;

    onStart == null ? showLoading() : onStart();

    try {
      final T response = await future;

      if (onSuccess != null) onSuccess(response);

      onComplete == null ? hideLoading() : onComplete();

      return response;
    } on ServiceUnavailableException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } on UnauthorizedException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } on TimeoutException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message ?? 'Timeout exception');
    } on NetworkException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } on JsonFormatException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } on NotFoundException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } on ApiException catch (exception) {
      _exception = exception;
    } on AppException catch (exception) {
      _exception = exception;
      showErrorMessage(exception.message);
    } catch (error) {
      _exception = AppException(message: "$error");
      logger.e("Controller>>>>>> error $error");
    }

    if (onError != null) onError(_exception);

    onComplete == null ? hideLoading() : onComplete();
  }

  @override
  void onClose() {
    _messageController.subject.isClosed ? _messageController.close() : null;
    _refreshController.subject.isClosed ? _refreshController.close() : null;
    _pageSateController.subject.isClosed ? _pageSateController.close() : null;
    super.onClose();
  }
}
