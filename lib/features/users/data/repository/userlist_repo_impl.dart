import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/users/data/datasource/userlist_remote_datasource.dart';
import 'package:chat_app/features/users/domain/repository/userlist_repo.dart';

class UserlistRepoImpl extends UserlistRepo {
  final UserlistRemoteDatasource remote;
  UserlistRepoImpl({required this.remote});
@override
  Stream<List<AppUser>> fetchAllUser(String currentUserId) {
    return remote.fetchAllUser(currentUserId);
  }

 @override
Future<AppUser?> getUserById(String uid) {
  return remote.getUserById(uid);
}
}