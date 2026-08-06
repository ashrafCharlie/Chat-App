import 'package:chat_app/features/auth/data/models/app_user_model.dart';
import 'package:chat_app/features/chat/data/datasource/chat_list_data_source/chat_list_remote_data_source.dart';
import 'package:chat_app/features/chat/data/model/chat_room_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatListRemoteDataSourceImpl implements ChatListRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Stream<List<AppUserModel>> getAlluser() {
    return _firestore.collection('users').snapshots().map((snapshot) {
      return snapshot.docs
          .map((docs) {
            return AppUserModel.fromMap(docs.data());
          })
          .where((user) {
            return  user.uid != _auth.currentUser!.uid;
          })
          .toList();
    });
  }

  @override
  Stream<ChatRoomModel> fetchChatRoomInfo(String roomId)  {
    try{
      return _firestore.collection('chat_rooms')
      .doc(roomId)
      .snapshots()
      .map((snapshot){
        return ChatRoomModel.fromMap(snapshot.data()!);
      });
    }catch(e){
      throw Exception("Error is : $e");
    }
  }
}
