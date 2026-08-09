import 'package:chat_app/features/chat_list/data/model/chat_room_model.dart';

abstract class ChatlistRemoteDataSource {
  Stream<List<ChatRoomModel>> fetchChatRooms(String currentUserId);
}