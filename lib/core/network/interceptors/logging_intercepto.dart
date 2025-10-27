import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class LoggingInterceptor extends Interceptor {
  final Logger _logger;

  LoggingInterceptor(this._logger);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _logger.i (
      '''
      REQUEST[${options.method}] => ${options.uri}
      Headers: ${options.headers}
      QueryParameters: ${options.queryParameters}
      Data: ${options.data}
      ''');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _logger.i (
      '''
      RESPONSE[${response.statusCode}] => ${response.requestOptions.uri}
      Data: ${response.data}
      ''');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _logger.e (
      '''
      ERROR[${err.response?.statusCode}] => ${err.requestOptions.uri}
      Message: ${err.message}
      ''');
    super.onError(err, handler);
  }
}