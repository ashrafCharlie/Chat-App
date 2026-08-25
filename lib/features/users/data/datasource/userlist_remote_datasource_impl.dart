import 'package:chat_app/features/auth/data/models/app_user_model.dart';
import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/users/data/datasource/userlist_remote_datasource.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserlistRemoteDatasourceImpl extends UserlistRemoteDatasource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  @override
  Stream<List<AppUser>> fetchAllUser(String currentUserId) {
    try{
    return  _firestore.collection('users').snapshots().map((snapshot){
       return snapshot.docs.map((doc)=>AppUserModel.fromMap(doc.data())).where((user)=>user.uid != currentUserId).toList();
      });

    }catch(e){
      throw Exception("Error is : $e");
    }
  }

  @override
Future<AppUser?> getUserById(String uid) async {
  try {
    final doc = await _firestore
        .collection('users')
        .doc(uid)
        .get();

    if (!doc.exists) {
      return null;
    }

    return AppUserModel.fromMap(doc.data()!);
  } catch (e) {
    throw Exception("Failed to fetch user: $e");
  }
}
}