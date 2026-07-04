import 'package:dio/dio.dart';
import 'package:progressive_byte/core/constants/api_url.dart';
import 'package:progressive_byte/features/auth/data/datasources/auth_local_data_source.dart';

class AuthInterceptor extends Interceptor {
  final AuthLocalDataSource _local;
  final void Function()? onSessionExpired;

  // Prevents multiple concurrent refresh calls
  bool _isRefreshing = false;

  AuthInterceptor(this._local, {this.onSessionExpired});

  // Attach Bearer token to every outgoing request
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _local.getAccessToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  // Returns true only for expired-token 401s (code == "UNAUTHORIZED").
  // Ignores other 401s like INVALID_CREDENTIALS so login errors are not retried.
  bool _isExpiredToken(DioException err) {
    if (err.response?.statusCode != 401) return false;
    final data = err.response?.data;
    if (data is Map) {
      final code = data['error']?['code'] as String?;
      return code == 'UNAUTHORIZED';
    }
    return false;
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (_isExpiredToken(err) && !_isRefreshing) {
      _isRefreshing = true;
      try {
        final newToken = await _tryRefresh();
        if (newToken != null) {
          // Retry the original request with the new token
          final retried = await _retry(err.requestOptions, newToken);
          handler.resolve(retried);
          return;
        }
      } catch (_) {
        await _clearSession();
        onSessionExpired?.call();
      } finally {
        _isRefreshing = false;
      }
    }
    handler.next(err);
  }

  Future<String?> _tryRefresh() async {
    final refreshToken = _local.getRefreshToken();
    if (refreshToken == null) {
      await _clearSession();
      onSessionExpired?.call();
      return null;
    }

    // Use a separate Dio to avoid triggering this interceptor again
    final refreshDio = Dio(BaseOptions(
      baseUrl: ApiUrl.baseUrl,
      headers: {'Content-Type': 'application/json'},
    ));

    final response = await refreshDio.post(
      ApiUrl.refresh,
      data: {'refresh_token': refreshToken},
    );

    final newAccessToken = response.data['access_token'] as String;
    final newRefreshToken = response.data['refresh_token'] as String;

    await _local.saveTokens(accessToken: newAccessToken, refreshToken: newRefreshToken);

    return newAccessToken;
  }

  Future<Response> _retry(RequestOptions requestOptions, String token) {
    final retryDio = Dio(BaseOptions(
      baseUrl: ApiUrl.baseUrl,
      headers: {'Content-Type': 'application/json'},
    ));
    requestOptions.headers['Authorization'] = 'Bearer $token';
    return retryDio.post(requestOptions.path, data: requestOptions.data);
  }

  Future<void> _clearSession() async {
    await _local.clearTokens();
    await _local.clearUser();
  }
}
