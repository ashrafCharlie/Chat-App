sealed class AuthEvent {}

class CheckAuthStatusEvent extends AuthEvent {}

class SignUpEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;
  SignUpEvent({
    required this.name,
    required this.email,
    required this.password,
  });
}

class SignInEvent extends AuthEvent {
  final String email;
  final String password;
  SignInEvent({required this.email, required this.password});
}

class LogoutEvent extends AuthEvent {}

class AccoutDeleteEvent extends AuthEvent {}

class ResetAccountEvent extends AuthEvent {
  final String email;
  ResetAccountEvent({required this.email});
}

class SignInWithGoolge extends AuthEvent{}
