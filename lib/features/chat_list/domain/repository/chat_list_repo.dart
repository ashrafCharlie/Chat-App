import 'package:chat_app/features/chat_list/domain/entities/chat_room_entity.dart';

abstract class ChatListRepo {
 
  Stream<List<ChatRoomEntity>> fetchChatRooms(String currentUserId);

}