import 'package:dio/dio.dart';
import 'package:progressive_byte/core/utils/logger.dart';

class ApiLoggerInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final uri = options.uri.toString();
    printD(
      '[API REQUEST] ${options.method} $uri'
      '${options.queryParameters.isNotEmpty ? '\nquery: ${options.queryParameters}' : ''}'
      '${options.headers.isNotEmpty ? '\nheaders: ${options.headers}' : ''}'
      '${options.data != null ? '\nbody: ${options.data}' : ''}',
    );
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    printI(
      '[API RESPONSE] ${response.requestOptions.method} ${response.requestOptions.uri}'
      '\nstatus: ${response.statusCode}'
      '\ndata: ${response.data}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    printE(
      '[API ERROR] ${err.requestOptions.method} ${err.requestOptions.uri}'
      '\nstatus: ${err.response?.statusCode}'
      '\nmessage: ${err.message}'
      '${err.response?.data != null ? '\ndata: ${err.response?.data}' : ''}',
    );

    handler.next(err);
  }
}
