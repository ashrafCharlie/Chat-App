import 'package:chat_app/features/chat_room/domain/entities/message.dart';
import 'package:equatable/equatable.dart';

sealed class ChatRoomBlocState extends Equatable{
  @override
  List<Object?> get props => [];
}

class ChatRoomInitState extends ChatRoomBlocState {}

class ChatRoomLoadingState extends ChatRoomBlocState {}

class ChatRoomLoadedState extends ChatRoomBlocState {
  final List<Message> messages;
  ChatRoomLoadedState({required this.messages});
  @override
  List<Object?> get props => [messages];
}

class ChatRoomErrorState extends ChatRoomBlocState {
  final String errorMsg;
  ChatRoomErrorState({required this.errorMsg});
  @override
  List<Object?> get props => [errorMsg];
}

class MessageSentSuccessState extends ChatRoomBlocState{}
