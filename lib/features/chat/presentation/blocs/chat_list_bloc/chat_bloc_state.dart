import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:equatable/equatable.dart';

sealed class ChatListBlocState  extends Equatable{
@override
  List<Object?> get props => [];  
}

class ChatListInitState extends ChatListBlocState {}

class ChatListLoadingState extends ChatListBlocState {}

class ChatListLoadedState extends ChatListBlocState {
  final List<AppUser> chatList;
  ChatListLoadedState({required this.chatList});
  @override
  List<Object?> get props => [chatList];

}

class ChatListErrorState extends ChatListBlocState {
  final String errorMsg;
  ChatListErrorState({required this.errorMsg});
  @override
  List<Object?> get props => [errorMsg];
}
