import 'package:dio/dio.dart';
import 'package:uniconfess/app/app.logger.dart';

class ApiInterceptor extends Interceptor {
  final log = getLogger('ApiInterceptor');

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    log.i('API Request: [${options.method}] ${options.uri}');
    
    // Inject token here in the future
    // options.headers['Authorization'] = 'Bearer YOUR_TOKEN';

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    log.i('API Response: [${response.statusCode}] ${response.requestOptions.uri}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    log.e('API Error: [${err.response?.statusCode}] ${err.requestOptions.uri}');
    log.e('Message: ${err.message}');
    super.onError(err, handler);
  }
}
