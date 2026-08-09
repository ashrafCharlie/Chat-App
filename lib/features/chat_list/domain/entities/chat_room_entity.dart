import 'package:equatable/equatable.dart';

class ChatRoomEntity extends Equatable {
  final List<String> participants;
  final String roomId;
  final String lastMessage;
  final String lastSenderId;

  final DateTime lastMessageTime;

 const ChatRoomEntity({
  required this.participants,
    required this.roomId, 
    required this.lastMessage,
     required this.lastSenderId, 
     required this.lastMessageTime
  });

  @override
  List<Object?> get props => [participants,roomId,lastMessage];

}