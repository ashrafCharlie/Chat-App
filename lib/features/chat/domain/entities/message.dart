import 'package:equatable/equatable.dart';

class Message extends Equatable {
  final String? id;
  final String message;
  final String senderId;
  final String receiverId;
  final String roomId;
  final DateTime sendTime;

  const Message({
    this.id,
    required this.message,
    required this.senderId,
    required this.receiverId,
    required this.roomId,
    required this.sendTime,
  });
  @override
  List<Object?> get props => [message, senderId, receiverId, roomId, sendTime,id];
}
