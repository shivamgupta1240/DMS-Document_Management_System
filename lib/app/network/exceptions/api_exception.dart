import '/app/network/exceptions/base_api_exception.dart';

class ApiException extends BaseApiException {
  // ignore: use_super_parameters
  ApiException({
    required int httpCode,
    required String status,
    String message = "",
  }) : super(httpCode: httpCode, status: status, message: message);
}
