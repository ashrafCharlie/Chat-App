import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:equatable/equatable.dart';

sealed class UserListCubitState  extends Equatable{
  @override
  List<Object?> get props => [];

}

class UserListInitState extends UserListCubitState{
}

class UserListLoadingState extends UserListCubitState{
  
}

class UserListLoadedState extends UserListCubitState{
 final List<AppUser> users;
  UserListLoadedState({ required this.users});
  @override
  List<Object?> get props => [users];
}

class UserListErrorState extends UserListCubitState{
  final String errorMsg;
  UserListErrorState({required this.errorMsg});
  @override
  List<Object?> get props => [errorMsg];
}