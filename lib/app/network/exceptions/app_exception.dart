import '/app/network/exceptions/base_exception.dart';

class AppException extends BaseException {
  // ignore: use_super_parameters
  AppException({
    String message = "",
  }) : super(message: message);
}
