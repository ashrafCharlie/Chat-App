import 'package:chat_app/features/chat_room/data/datasource/chat_room_data_source/chat_room_remote_datasource.dart';
import 'package:chat_app/features/chat_list/data/model/chat_room_model.dart';
import 'package:chat_app/features/chat_room/data/model/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRoomRemoteImpl implements ChatRoomRemote {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

@override
Future<void> sendMessage(MessageModel message) async {
  try {
    final roomRef =
        _firestore.collection('chat_rooms').doc(message.roomId);

    await roomRef.set(
      {
        'roomId': message.roomId,
        'participants': [
          message.senderId,
          message.receiverId,
        ],
        'lastMessage': message.message,
        'lastSenderId': message.senderId,
        'lastMessageTime': Timestamp.fromDate(
          message.sendTime,
        ),
      },
      SetOptions(merge: true),
    );

    await roomRef
        .collection('messages')
        .add(message.toMap());
  } catch (e) {
    throw Exception("Message Send failed: $e");
  }
}


  @override
  Stream<List<MessageModel>> fetchMessages(String roomId) {
    try {
     return _firestore
          .collection('chat_rooms')
          .doc(roomId)
          .collection('messages')
          .orderBy('sendTime',descending: true)
          .snapshots()
          .map((snapshot) {
            return snapshot.docs.map(
              (doc)=>MessageModel.fromMap(doc.data(), doc.id)
            ).toList();
          });
    } catch (e) {
      throw Exception("Some error Occured: $e");
    }
  }

  @override
  Future<void> updateChatRoom(ChatRoomModel chatRoomModel) async {
    try{
      final roomRef = _firestore.collection('chat_rooms').doc(chatRoomModel.roomId);
      final doc = await roomRef.get();
      if(!doc.exists){
        await roomRef.set(chatRoomModel.toMap());
      }else{
        await roomRef.update(chatRoomModel.toMap());
      }
    }catch(e){
      throw Exception('Error is : $e');
    }
  }
}
