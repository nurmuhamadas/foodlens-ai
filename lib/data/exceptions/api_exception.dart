import 'package:foodlens_ai/data/exceptions/app_exception.dart';

enum ApiErrorType { network, server, client, unknown }

class ApiException extends AppException {
  final ApiErrorType type;

  ApiException(super.message, {this.type = .unknown});
}
