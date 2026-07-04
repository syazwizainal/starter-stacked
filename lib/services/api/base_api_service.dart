import 'package:dio/dio.dart';
import 'package:uniconfess/flavors.dart';
import 'package:uniconfess/services/api/api_interceptor.dart';
import 'package:uniconfess/services/api/api_response.dart';

abstract class BaseApiService {
  late final Dio dio;

  BaseApiService() {
    dio = Dio(
      BaseOptions(
        baseUrl: F.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    
    dio.interceptors.add(ApiInterceptor());
  }

  Future<ApiResponse<T>> handleRequest<T>(Future<Response> request, T Function(dynamic) mapper) async {
    try {
      final response = await request;
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiSuccess(mapper(response.data));
      } else {
        return ApiError(
          statusCode: response.statusCode,
          message: 'Received unexpected status code: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      return _handleDioError<T>(e);
    } catch (e) {
      return ApiError(message: e.toString());
    }
  }

  ApiError<T> _handleDioError<T>(DioException e) {
    String message;
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        message = 'Connection timed out';
        break;
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        switch (statusCode) {
          case 400:
            message = 'Bad request';
            break;
          case 401:
            message = 'Unauthorized';
            break;
          case 403:
            message = 'Forbidden';
            break;
          case 404:
            message = 'Not found';
            break;
          case 500:
            message = 'Internal server error';
            break;
          default:
            message = 'Server error: $statusCode';
        }
        break;
      case DioExceptionType.cancel:
        message = 'Request cancelled';
        break;
      default:
        message = 'Network error occurred';
        break;
    }
    return ApiError(statusCode: e.response?.statusCode, message: message);
  }
}
