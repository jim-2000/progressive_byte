import 'package:progressive_byte/core/constants/api_url.dart';
import 'package:progressive_byte/core/network/api_client.dart';
import 'package:progressive_byte/features/auth/data/models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> signin(String email, String password);
  Future<AuthResponseModel> signup(String name, String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSourceImpl(this._apiClient);

  @override
  Future<AuthResponseModel> signin(String email, String password) async {
    final response = await _apiClient.post(
      ApiUrl.login,
      body: {'email': email, 'password': password},
    );

    if (!response.success) throw Exception(response.error);

    return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<AuthResponseModel> signup(String name, String email, String password) async {
    final response = await _apiClient.post(
      ApiUrl.register,
      body: {'full_name': name, 'email': email, 'password': password},
    );

    if (!response.success) throw Exception(response.error);

    return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
  }
}
