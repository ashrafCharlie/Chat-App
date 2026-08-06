import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/chat/domain/entities/chat_room.dart';

abstract class ChatListRepo {
  Stream<List<AppUser>> getAllUser();
  Stream<ChatRoom> fetchChatRoomInfo(String roomId);
}
