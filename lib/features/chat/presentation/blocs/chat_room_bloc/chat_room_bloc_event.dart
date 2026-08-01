import 'package:equatable/equatable.dart';

sealed class ChatRoomBlocEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MessageSendEvent extends ChatRoomBlocEvent {
  final String message;
  final String receiverId;
  final String roomId;
  MessageSendEvent({
    required this.message,
    required this.receiverId,
    required this.roomId,
  });
  @override
  List<Object?> get props => [message, receiverId, roomId];
}

class MessageFetchEvent extends ChatRoomBlocEvent {
  final String roomId;
  MessageFetchEvent({required this.roomId});
}
