import 'package:chat_app/features/auth/domain/entities/app_user.dart';

abstract class UserlistRemoteDatasource {
  
  Stream<List<AppUser>> fetchAllUser(String currentUserId);
   Future<AppUser?> getUserById(String uid);
}