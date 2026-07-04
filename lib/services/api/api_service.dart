import 'package:dio/dio.dart';
import 'package:uniconfess/services/api/api_response.dart';
import 'package:uniconfess/services/api/base_api_service.dart';

class ApiService extends BaseApiService {
  
  Future<ApiResponse<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic) mapper,
  }) {
    return handleRequest(
      dio.get(path, queryParameters: queryParameters),
      mapper,
    );
  }

  Future<ApiResponse<T>> post<T>(
    String path, {
    dynamic data,
    required T Function(dynamic) mapper,
  }) {
    return handleRequest(
      dio.post(path, data: data),
      mapper,
    );
  }

  Future<ApiResponse<T>> put<T>(
    String path, {
    dynamic data,
    required T Function(dynamic) mapper,
  }) {
    return handleRequest(
      dio.put(path, data: data),
      mapper,
    );
  }

  Future<ApiResponse<T>> patch<T>(
    String path, {
    dynamic data,
    required T Function(dynamic) mapper,
  }) {
    return handleRequest(
      dio.patch(path, data: data),
      mapper,
    );
  }

  Future<ApiResponse<T>> delete<T>(
    String path, {
    dynamic data,
    required T Function(dynamic) mapper,
  }) {
    return handleRequest(
      dio.delete(path, data: data),
      mapper,
    );
  }
}
