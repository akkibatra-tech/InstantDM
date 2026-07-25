import 'package:flutter_test/flutter_test.dart';
import 'package:instantdm_frontend/features/auth/domain/entities/user_entity.dart';
import 'package:instantdm_frontend/features/auth/domain/repositories/auth_repository.dart';
import 'package:instantdm_frontend/features/auth/presentation/controllers/auth_controller.dart';
import 'package:instantdm_frontend/features/auth/presentation/controllers/auth_state.dart';

class MockAuthRepository implements AuthRepository {
  @override
  Future<UserEntity> loginWithEmail({required String email, required String password}) async {
    if (email == 'alex@acme.com' && password == 'password123') {
      return const UserEntity(
        id: 'usr_123',
        email: 'alex@acme.com',
        fullName: 'Alex Vance',
        isEmailVerified: true,
      );
    }
    throw Exception('Invalid credentials');
  }

  @override
  Future<UserEntity> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  }) async {
    return UserEntity(id: 'usr_999', email: email, fullName: fullName);
  }

  @override
  Future<UserEntity> loginWithGoogle() async => throw UnimplementedError();

  @override
  Future<UserEntity> loginWithApple() async => throw UnimplementedError();

  @override
  Future<void> requestForgotPasswordOtp({required String email}) async {}

  @override
  Future<bool> verifyOtp({required String email, required String otp}) async => true;

  @override
  Future<void> logout() async {}

  @override
  Future<UserEntity?> getCurrentUser() async => null;
}

void main() {
  group('AuthController Tests', () {
    late MockAuthRepository mockRepository;
    late AuthController authController;

    setUp(() {
      mockRepository = MockAuthRepository();
      authController = AuthController(mockRepository);
    });

    test('Initial state should be AuthStatus.initial', () {
      expect(authController.state.status, AuthStatus.initial);
      expect(authController.state.user, null);
    });

    test('Login success should update state to AuthStatus.authenticated', () async {
      await authController.login(email: 'alex@acme.com', password: 'password123');

      expect(authController.state.status, AuthStatus.authenticated);
      expect(authController.state.user?.email, 'alex@acme.com');
    });

    test('Login failure should update state to AuthStatus.error', () async {
      await authController.login(email: 'wrong@acme.com', password: 'badpassword');

      expect(authController.state.status, AuthStatus.error);
      expect(authController.state.user, null);
    });
  });
}
