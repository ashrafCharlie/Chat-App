import 'package:equatable/equatable.dart';

class ChatRoom extends Equatable {
  final String roomId;
  final String lastMessage;
  final String lastSenderId;
  final DateTime lastMessageTime;

 const ChatRoom({
    required this.roomId, 
    required this.lastMessage,
     required this.lastSenderId, 
     required this.lastMessageTime
  });

  @override
  List<Object?> get props => [roomId,lastMessage, lastSenderId, lastMessageTime];

}