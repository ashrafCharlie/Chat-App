import 'package:chat_app/features/chat/data/datasource/chat_room_data_source/chat_room_remote_datasource.dart';
import 'package:chat_app/features/chat/data/model/chat_room_model.dart';
import 'package:chat_app/features/chat/data/model/message_model.dart';
import 'package:chat_app/features/chat/domain/entities/chat_room.dart';
import 'package:chat_app/features/chat/domain/entities/message.dart';
import 'package:chat_app/features/chat/domain/repository/chat_room_repo.dart';

class ChatRoomRepoImpl implements ChatRoomRepo {
  final ChatRoomRemote remote;
  ChatRoomRepoImpl({required this.remote});
  @override
  Future<void> sendMessage(Message message) async {
    final messageModel = MessageModel.fromEntity(message);
    await remote.sendMessage(messageModel);
    final chatRoom = ChatRoom(
      roomId: messageModel.roomId, 
      lastMessage: messageModel.message,
       lastSenderId: messageModel.senderId,
        lastMessageTime: messageModel.sendTime);
    final chatRoomModel = ChatRoomModel.fromEntity(chatRoom);
  await  remote.updateChatRoom(chatRoomModel);
  }

  @override
  Stream<List<Message>> fetchMessages(String roomId) {
   return remote.fetchMessages(roomId);
  }

}
