import 'package:chat_app/features/chat_list/data/data_source/chatlist_remote_data_source.dart';
import 'package:chat_app/features/chat_list/data/model/chat_room_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatlistRemoteDataSourceImpl implements ChatlistRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  @override
Stream<List<ChatRoomModel>> fetchChatRooms(
  String currentUserId,
) {
  return _firestore
      .collection('chat_rooms')
      .where(
        'participants',
        arrayContains: currentUserId,
      )
      .orderBy(
        'lastMessageTime',
        descending: true,
      )
      .snapshots()
      .map((snapshot) {
        return snapshot.docs.map((doc) {
          return ChatRoomModel.fromMap(doc.data());
        }).toList();
      });
}
}