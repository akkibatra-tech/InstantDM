import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> loginWithEmail({
    required String email,
    required String password,
  });

  Future<UserEntity> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  });

  Future<UserEntity> loginWithGoogle();

  Future<UserEntity> loginWithApple();

  Future<void> requestForgotPasswordOtp({required String email});

  Future<bool> verifyOtp({required String email, required String otp});

  Future<void> logout();

  Future<UserEntity?> getCurrentUser();
}
