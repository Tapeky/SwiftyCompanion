import 'package:dio/dio.dart';
import '../../error/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw TimeoutException(
          message: 'Timeout',
        );

      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode;
        final message = err.response?.data?['error'] ?? 'Server Error';

        if (statusCode == 404) {
          throw NotFoundException(message: message);
        } else if (statusCode == 401 || statusCode == 403) {
          throw AuthenticationException(message: message);
        } else if (statusCode != null && statusCode >= 500) {
          throw ServerException(message: message, statusCode: statusCode);
        } else {
          throw ServerException(message: message, statusCode: statusCode);
        }

      case DioExceptionType.connectionError:
        throw NetworkException(
          message: 'No internet connection',
        );

      case DioExceptionType.cancel:
        throw Exception('Request cancelled');

      default:
        throw ServerException(
          message: 'An unknown error occurred',
        );
    }
  }
}