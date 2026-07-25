import '../../../../core/network/dio_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../models/user_model.dart';
import '../models/auth_tokens_model.dart';

class AuthRemoteDatasource {
  final DioClient _dioClient;

  AuthRemoteDatasource(this._dioClient);

  Future<Map<String, dynamic>> loginWithEmail({
    required String email,
    required String password,
  }) async {
    final response = await _dioClient.dio.post(
      ApiEndpoints.login,
      data: {
        'email': email,
        'password': password,
      },
    );

    final tokens = AuthTokensModel.fromJson(response.data);
    final user = UserModel.fromJson(response.data['user']);
    return {'tokens': tokens, 'user': user};
  }

  Future<Map<String, dynamic>> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final response = await _dioClient.dio.post(
      ApiEndpoints.register,
      data: {
        'email': email,
        'password': password,
        'full_name': fullName,
      },
    );

    final tokens = AuthTokensModel.fromJson(response.data);
    final user = UserModel.fromJson(response.data['user']);
    return {'tokens': tokens, 'user': user};
  }

  Future<UserModel> getCurrentUser() async {
    final response = await _dioClient.dio.get(ApiEndpoints.me);
    return UserModel.fromJson(response.data);
  }
}
