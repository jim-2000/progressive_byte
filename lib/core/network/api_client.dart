import 'dart:io';
import 'package:dio/dio.dart';
import 'package:progressive_byte/core/constants/api_url.dart';
import 'package:progressive_byte/core/network/interceptor/api_logger_interceptor.dart';
import 'package:progressive_byte/core/network/interceptor/auth_interceptor.dart';
import 'package:progressive_byte/core/network/response/api_response.dart';
import 'package:progressive_byte/core/utils/logger.dart';
import 'package:progressive_byte/env.dart';
import 'package:progressive_byte/features/auth/data/datasources/auth_local_data_source.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({
    required AuthLocalDataSource localDataSource,
    void Function()? onSessionExpired,
    String baseUrl = ApiUrl.baseUrl,
  }) : _dio = Dio() {
    _dio.options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    );

    _dio.interceptors.add(AuthInterceptor(localDataSource, onSessionExpired: onSessionExpired));

    if (Environment.DEV_MODE) {
      _dio.interceptors.add(ApiLoggerInterceptor());
    }
  }

  Future<ApiResponse> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return ApiResponse.success(response.data, statusCode: response.statusCode);
    } on DioException catch (e) {
      return ApiResponse.failure(_handleError(e), statusCode: e.response?.statusCode);
    } catch (e) {
      return ApiResponse.failure('Unexpected error: $e');
    }
  }

  Future<ApiResponse> patch(String path, {Map<String, dynamic>? body}) async {
    try {
      final response = await _dio.patch(path, data: body);
      return ApiResponse.success(response.data, statusCode: response.statusCode);
    } on DioException catch (e) {
      return ApiResponse.failure(_handleError(e), statusCode: e.response?.statusCode);
    } catch (e) {
      return ApiResponse.failure('Unexpected error: $e');
    }
  }

  Future<ApiResponse> put(String path, {Map<String, dynamic>? body}) async {
    try {
      final response = await _dio.put(path, data: body);
      return ApiResponse.success(response.data, statusCode: response.statusCode);
    } on DioException catch (e) {
      return ApiResponse.failure(_handleError(e), statusCode: e.response?.statusCode);
    } catch (e) {
      return ApiResponse.failure('Unexpected error: $e');
    }
  }

  Future<ApiResponse> delete(String path) async {
    try {
      final response = await _dio.delete(path);
      return ApiResponse.success(response.data, statusCode: response.statusCode);
    } on DioException catch (e) {
      return ApiResponse.failure(_handleError(e), statusCode: e.response?.statusCode);
    } catch (e) {
      return ApiResponse.failure('Unexpected error: $e');
    }
  }

  Future<ApiResponse> post(String path, {Map<String, dynamic>? body}) async {
    try {
      final response = await _dio.post(path, data: body);
      printW('POST $path - Response: ${response.data}');
      return ApiResponse.success(response.data, statusCode: response.statusCode);
    } on DioException catch (e) {
      return ApiResponse.failure(_handleError(e), statusCode: e.response?.statusCode);
    } catch (e) {
      return ApiResponse.failure('Unexpected error: $e');
    }
  }

  String _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout. Please check your internet.';
      case DioExceptionType.connectionError:
        return 'Connection error. Please check your internet.';
      case DioExceptionType.sendTimeout:
        return 'Request timeout. Please try again.';
      case DioExceptionType.receiveTimeout:
        return 'Response timeout. Please try again later.';
      case DioExceptionType.badResponse:
        final data = e.response?.data;
        return (data is Map ? (data['error']?['message'] ?? data['message']) : null) ?? e.message ?? 'Unknown error';
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      default:
        if (e.error is SocketException) {
          return 'No internet connection. Please check your network.';
        }
        return 'Unexpected error occurred: ${e.message}';
    }
  }
}
