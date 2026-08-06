import 'package:chat_app/features/chat/domain/entities/message.dart';

abstract class ChatRoomRepo {
  Future<void> sendMessage(Message message);
  Stream<List<Message>>fetchMessages(String roomId);
  

}
