import 'package:chat_app/features/chat/data/datasource/chat_room_data_source/chat_room_remote_datasource.dart';
import 'package:chat_app/features/chat/data/model/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRoomRemoteImpl implements ChatRoomRemote {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<void> sendMessage(MessageModel message) async {
    try {
      //create room ref
      final roomRef = _firestore.collection('chat_rooms').doc(message.roomId);
      final doc = await roomRef.get();
      //check if doc exist
      if (!doc.exists) {
        await roomRef.set({});
      }
      await roomRef.collection('messages').add(message.toMap());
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
}
