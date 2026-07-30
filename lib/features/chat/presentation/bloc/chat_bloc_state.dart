import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:equatable/equatable.dart';

sealed class ChatBlocState  extends Equatable{
@override
  List<Object?> get props => [];  
}

class ChatInitState extends ChatBlocState {}

class ChatLoadingState extends ChatBlocState {}

class ChatLoadedState extends ChatBlocState {
  final List<AppUser> chatList;
  ChatLoadedState({required this.chatList});
  @override
  List<Object?> get props => [chatList];

}

class ChatErrorState extends ChatBlocState {
  final String errorMsg;
  ChatErrorState({required this.errorMsg});
  @override
  List<Object?> get props => [errorMsg];
}
