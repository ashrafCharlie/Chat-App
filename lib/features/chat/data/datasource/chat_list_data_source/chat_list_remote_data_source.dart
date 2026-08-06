import 'package:chat_app/features/auth/data/models/app_user_model.dart';
import 'package:chat_app/features/chat/data/model/chat_room_model.dart';

abstract class ChatListRemoteDataSource {
  Stream<List<AppUserModel>> getAlluser();
  Stream<ChatRoomModel> fetchChatRoomInfo(String roomId);
}
