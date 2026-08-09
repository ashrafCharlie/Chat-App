import 'package:chat_app/features/chat_list/data/data_source/chatlist_remote_data_source.dart';
import 'package:chat_app/features/chat_list/domain/entities/chat_room_entity.dart';
import 'package:chat_app/features/chat_list/domain/repository/chat_list_repo.dart';

class ChatListRepoImpl implements ChatListRepo{
  final ChatlistRemoteDataSource remote;
  ChatListRepoImpl({
    required this.remote
  });
  @override
  Stream<List<ChatRoomEntity>> fetchChatRooms(String currentUserId) {
   return remote.fetchChatRooms(currentUserId);
  }

}