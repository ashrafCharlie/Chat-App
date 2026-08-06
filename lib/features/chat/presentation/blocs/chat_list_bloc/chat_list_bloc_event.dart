import 'package:equatable/equatable.dart';

sealed class ChatListBlocEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class ChatListLoadEvent extends ChatListBlocEvent{}

class ChatRoomInfoEvent extends ChatListBlocEvent{
  final String roomId;
  ChatRoomInfoEvent({
    required this.roomId,
  });
  @override
  List<Object?> get props => [roomId];
}