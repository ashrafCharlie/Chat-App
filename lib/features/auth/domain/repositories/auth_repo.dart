import 'package:chat_app/features/auth/domain/entities/app_user.dart';

abstract class AuthRepo {
  Future<AppUser?> getCurrentser();
  Future<AppUser?> signUp({required String name, required String email, required String password});
  Future<AppUser?> signIn({required String email, required String password});
  Future<AppUser?> signInwithGoogle();
  Future<void> resetPassword({required String email});
  Future<void> logout();
  Future<void> deleteAccount();
}
