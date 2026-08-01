import 'package:chat_app/features/chat/data/datasource/chat_room_data_source/chat_room_remote_datasource.dart';
import 'package:chat_app/features/chat/data/model/message_model.dart';
import 'package:chat_app/features/chat/domain/entities/message.dart';
import 'package:chat_app/features/chat/domain/repository/chat_room_repo.dart';

class ChatRoomRepoImpl implements ChatRoomRepo {
  final ChatRoomRemote remote;
  ChatRoomRepoImpl({required this.remote});
  @override
  Future<void> sendMessage(Message message) async {
    final model = MessageModel.fromEntity(message);
    await remote.sendMessage(model);
  }

  @override
  Stream<List<Message>> fetchMessages(String roomId) {
   return remote.fetchMessages(roomId);
  }
}
