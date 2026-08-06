import 'package:chat_app/features/chat/domain/entities/chat_room.dart';

class ChatRoomModel extends ChatRoom{
const  ChatRoomModel(
    {required super.roomId, 
    required super.lastMessage,
     required super.lastSenderId,
      required super.lastMessageTime}
      );


  Map<String,dynamic> toMap(){
    return {
      'roomId': roomId,
      'lastMessage': lastMessage,
      'lastSenderId': lastSenderId,
      'lastMessageTime': lastMessageTime
    };
  }

  factory ChatRoomModel.fromMap(Map<String,dynamic> map){
    return ChatRoomModel(
      roomId: map['roomId'], 
      lastMessage: map['lastMessage'], 
      lastSenderId: map['lastSenderId'],
       lastMessageTime: map['lastMessageTime']);
  }

  factory ChatRoomModel.fromEntity(ChatRoom chatRoom ){
    return ChatRoomModel(
      roomId: chatRoom.roomId,
     lastMessage: chatRoom.lastMessage,
      lastSenderId: chatRoom.lastSenderId, 
      lastMessageTime: chatRoom.lastMessageTime);
  }
}