import 'package:chat_app/features/chat_room/domain/entities/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel extends Message{
 const MessageModel({
  required super.message, 
  required super.senderId,
   required super.receiverId,
    required super.roomId,
     required super.sendTime});


    Map<String,dynamic> toMap (){
      return {
        'message': message,
        'senderId' : senderId,
        'receiverId': receiverId,
        'roomId':roomId,
        'sendTime' : sendTime,
      };
    }

    factory MessageModel.fromMap(Map<String,dynamic> map,id){
      return MessageModel(
        message: map['message'],
         senderId: map['senderId'], 
         receiverId: map['receiverId'],
          roomId: map['roomId'], 
          sendTime: (map['sendTime'] as Timestamp).toDate());
    }

    factory MessageModel.fromEntity(Message message){
      return MessageModel(
        message: message.message,
        senderId: message.senderId,
         receiverId: message.receiverId,
          roomId: message.roomId,
          sendTime: message.sendTime);
    }

}