import 'package:chat_app/features/chat_list/domain/entities/chat_room_entity.dart';
import 'package:equatable/equatable.dart';

sealed  class ChatListBlocState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ChatListinitState extends ChatListBlocState{}

class ChatListLoadingState extends ChatListBlocState{}

class ChatListLoadedState extends ChatListBlocState{
  final List<ChatRoomEntity> chatrooms;
  ChatListLoadedState({
    required this.chatrooms
  });
  @override
  List<Object?> get props => [chatrooms];
}

class ChatListErrorState extends ChatListBlocState{
  final String errorMsg;
  ChatListErrorState({
    required this.errorMsg
  });

  @override
  List<Object?> get props => [errorMsg];
}