import 'package:chat_app/features/chat_room/domain/entities/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel extends Message {
  const MessageModel({
    super.id,
    required super.message,
    required super.senderId,
    required super.receiverId,
    required super.roomId,
    required super.sendTime,
  });

  //send data to firebase
  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'senderId': senderId,
      'receiverId': receiverId,
      'roomId': roomId,
      'sendTime': sendTime,
    };
  }

  //get data from  firebase
  factory MessageModel.fromMap(Map<String, dynamic> map, String id) {
    return MessageModel(
      id: id,
      message: map['message'],
      senderId: map['senderId'],
      receiverId: map['receiverId'],
      roomId: map['roomId'],
      sendTime: (map['sendTime'] as Timestamp).toDate(),
    );
  }

  
  //for Entites to model
  factory MessageModel.fromEntity(Message message) {
    return MessageModel(
      message: message.message,
      senderId: message.senderId,
      receiverId: message.receiverId,
      roomId: message.roomId,
      sendTime: message.sendTime,
    );
  }
}
