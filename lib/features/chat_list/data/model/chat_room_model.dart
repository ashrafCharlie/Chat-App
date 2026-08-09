import 'package:chat_app/features/chat_list/domain/entities/chat_room_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRoomModel extends ChatRoomEntity{
const  ChatRoomModel(
    {
      required super.participants,
      required super.roomId, 
    required super.lastMessage,
     required super.lastSenderId,
      required super.lastMessageTime}
      );


  Map<String,dynamic> toMap(){
    return {
      'participants': participants,
      'roomId': roomId,
      'lastMessage': lastMessage,
      'lastSenderId': lastSenderId,
      'lastMessageTime': lastMessageTime
    };
  }

  factory ChatRoomModel.fromMap(Map<String,dynamic> map){
    return ChatRoomModel(
      participants:List<String>.from( map['participants']),
      roomId: map['roomId'], 
      lastMessage: map['lastMessage'], 
      lastSenderId: map['lastSenderId'],
      lastMessageTime:( map['lastMessageTime'] as Timestamp).toDate(),
       );
  }

  factory ChatRoomModel.fromEntity(ChatRoomEntity chatRoom ){
    return ChatRoomModel(
      participants: chatRoom.participants,
      roomId: chatRoom.roomId,
     lastMessage: chatRoom.lastMessage,
      lastSenderId: chatRoom.lastSenderId, 
      lastMessageTime: chatRoom.lastMessageTime);
  }
}