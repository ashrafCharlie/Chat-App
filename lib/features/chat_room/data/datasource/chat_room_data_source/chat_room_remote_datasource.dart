import 'package:chat_app/features/chat_list/data/model/chat_room_model.dart';
import 'package:chat_app/features/chat_room/data/model/message_model.dart';

abstract class ChatRoomRemote {
  Future<void> sendMessage(MessageModel message);
  Future<void> updateChatRoom(ChatRoomModel chatRoomModel);
  Stream<List<MessageModel>> fetchMessages(String roomId);
}
