import 'dart:io';
import 'package:dio/dio.dart';
import 'package:progressive_byte/core/constants/api_url.dart';
import 'package:progressive_byte/core/network/interceptor/api_logger_interceptor.dart';
import 'package:progressive_byte/core/network/response/api_response.dart';
import 'package:progressive_byte/env.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({String baseUrl = ApiUrl.baseUrl}) : _dio = Dio() {
    _dio.options = BaseOptions(baseUrl: baseUrl, connectTimeout: const Duration(seconds: 30), receiveTimeout: const Duration(seconds: 30), headers: {'Content-Type': 'application/json'});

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
        final statusCode = e.response?.statusCode;
        final serverMessage = e.response?.data['message'] ?? e.message;
        errorMessage = "Server error ($statusCode): $serverMessage";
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
