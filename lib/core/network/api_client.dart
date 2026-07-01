import 'dart:io';
import 'package:dio/dio.dart';
import 'package:progressive_byte/core/constants/api_url.dart';
import 'package:progressive_byte/core/network/interceptor/api_logger_interceptor.dart';
import 'package:progressive_byte/core/network/response/api_response.dart';
import 'package:progressive_byte/core/utils/logger.dart';
import 'package:progressive_byte/env.dart';
import 'package:progressive_byte/service/local_storage_service.dart';

class ApiClient {
  final LocalStorageService localStorageService;
  final Dio _dio;

  ApiClient({required this.localStorageService, String baseUrl = ApiUrl.baseUrl}) : _dio = Dio() {
    _dio.options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${localStorageService.getToken()}',
      },
    );

    if (Environment.DEV_MODE) {
      _dio.interceptors.add(ApiLoggerInterceptor());
    }
  }

  /// GET method
  Future<ApiResponse> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return ApiResponse.success(response.data, statusCode: response.statusCode);
    } on DioException catch (e) {
      final errorMessage = _handleError(e);
      return ApiResponse.failure(errorMessage, statusCode: e.response?.statusCode);
    } catch (e) {
      return ApiResponse.failure("Unexpected error: $e");
    }
  }

  /// POST method
  Future<ApiResponse> post(String path, {Map<String, dynamic>? body}) async {
    try {
      final response = await _dio.post(path, data: body);
      printW('POST $path - Response: ${response.data}');
      return ApiResponse.success(response.data, statusCode: response.statusCode);
    } on DioException catch (e) {
      final errorMessage = _handleError(e);
      return ApiResponse.failure(errorMessage, statusCode: e.response?.statusCode);
    } catch (e) {
      return ApiResponse.failure("Unexpected error: $e");
    }
  }

  /// Handle DioException and return proper error message
  String _handleError(DioException e) {
    String errorMessage;

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        errorMessage = "Connection timeout. Please check your internet.";
        break;
      case DioExceptionType.connectionError:
        errorMessage = "Connection error. Please check your internet.";
        break;
      case DioExceptionType.sendTimeout:
        errorMessage = "Request timeout. Please try again.";
        break;
      case DioExceptionType.receiveTimeout:
        errorMessage = "Response timeout. Please try again later.";
        break;
      case DioExceptionType.badResponse:
        final data = e.response?.data;
        final serverMessage = (data is Map ? (data['error']?['message'] ?? data['message']) : null) ?? e.message ?? 'Unknown error';
        errorMessage = serverMessage;
        break;
      case DioExceptionType.cancel:
        errorMessage = "Request was cancelled.";
        break;

      case DioExceptionType.unknown:
      default:
        // Detect no internet
        if (e.error is SocketException) {
          errorMessage = "No internet connection. Please check your network.";
        } else {
          errorMessage = "Unexpected error occurred: ${e.message}";
        }
        break;
    }

    return errorMessage;
  }
}
