import '../../../../core/storage/secure_storage.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/auth_tokens_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _remoteDatasource;
  final SecureStorageService _secureStorage;

  AuthRepositoryImpl(this._remoteDatasource, this._secureStorage);

  @override
  Future<UserEntity> loginWithEmail({
    required String email,
    required String password,
  }) async {
    final result = await _remoteDatasource.loginWithEmail(email: email, password: password);
    final tokens = result['tokens'] as AuthTokensModel;
    final user = result['user'] as UserEntity;

    await _secureStorage.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    );

    return user;
  }

  @override
  Future<UserEntity> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final result = await _remoteDatasource.signUpWithEmail(
      email: email,
      password: password,
      fullName: fullName,
    );
    final tokens = result['tokens'] as AuthTokensModel;
    final user = result['user'] as UserEntity;

    await _secureStorage.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    );

    return user;
  }

  @override
  Future<UserEntity> loginWithGoogle() async {
    // OAuth Google flow placeholder interface implementation
    throw UnimplementedError('Google Auth handler integration');
  }

  @override
  Future<UserEntity> loginWithApple() async {
    // OAuth Apple flow placeholder interface implementation
    throw UnimplementedError('Apple Auth handler integration');
  }

  @override
  Future<void> requestForgotPasswordOtp({required String email}) async {
    // Forgot Password OTP request API trigger
  }

  @override
  Future<bool> verifyOtp({required String email, required String otp}) async {
    return true;
  }

  @override
  Future<void> logout() async {
    await _secureStorage.clearTokens();
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final token = await _secureStorage.getAccessToken();
    if (token == null) return null;
    return await _remoteDatasource.getCurrentUser();
  }
}
