import 'package:chat_app/features/auth/data/models/app_user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AppUserModel?> getCurrentser();
  Future<AppUserModel?> signUp({required String name, required String email, required String password});
  Future<AppUserModel?> signIn({required String email, required String password});
  Future<AppUserModel?> signInwithGoogle();
  Future<void> resetPassword({required String email});
  Future<void> logout();
  Future<void> deleteAccount();

}