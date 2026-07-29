import 'package:chat_app/features/auth/domain/entities/app_user.dart';

sealed class AuthState {}

class AuthInitState extends AuthState {}

class AuthLoadingState extends AuthState {}

class AuthenticateState extends AuthState {
  final AppUser user;
  AuthenticateState({required this.user});
}

class UnAuthenticateState extends AuthState {}

class AuthErrorState extends AuthState {
  final String errorMsg;
  AuthErrorState({required this.errorMsg});
}
