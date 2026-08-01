import 'package:chat_app/features/chat/data/model/message_model.dart';

abstract class ChatRoomRemote {
  Future<void> sendMessage(MessageModel message);
  Stream<List<MessageModel>> fetchMessages(String roomId);
}
