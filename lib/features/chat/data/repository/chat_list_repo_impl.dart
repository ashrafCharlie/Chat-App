import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/chat/data/datasource/chat_list_data_source/chat_list_remote_data_source.dart';
import 'package:chat_app/features/chat/domain/entities/chat_room.dart';
import 'package:chat_app/features/chat/domain/repository/chat_list_repo.dart';

class ChatListRepoImpl implements ChatListRepo {
  final ChatListRemoteDataSource  remote;
  const ChatListRepoImpl({required this.remote});
  @override
  Stream<List<AppUser>> getAllUser() {
    return remote.getAlluser();
  }

  @override
  Stream<ChatRoom> fetchChatRoomInfo(String roomId) {
   return remote.fetchChatRoomInfo(roomId);
  }
}
