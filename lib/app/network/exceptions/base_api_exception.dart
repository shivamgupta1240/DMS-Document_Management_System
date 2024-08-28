import '/app/network/exceptions/app_exception.dart';

abstract class BaseApiException extends AppException {
  final int httpCode;
  final String status;

  // ignore: use_super_parameters
  BaseApiException({this.httpCode = -1, this.status = "", String message = ""})
      : super(message: message);
}
