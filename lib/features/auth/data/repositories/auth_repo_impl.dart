import 'package:chat_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/auth/domain/repositories/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource remote;
  AuthRepoImpl({required this.remote});

  @override
  Future<AppUser?> getCurrentUser() async {
    return await remote.getCurrentser();
  }

  @override
  Future<AppUser?> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    return await remote.signUp(name: name, email: email, password: password);
  }

  @override
  Future<AppUser?> signIn({
    required String email,
    required String password,
  }) async {
    return await remote.signIn(email: email, password: password);
  }

  @override
  Future<void> resetPassword({required String email}) async {
    await remote.resetPassword(email: email);
  }

  @override
  Future<AppUser?> signInwithGoogle() async {
   return await remote.signInwithGoogle();
  }

  @override
  Future<void> logout() async {
    await remote.logout();
  }

  @override
  Future<void> deleteAccount() async {
    await remote.deleteAccount();
  }
}
