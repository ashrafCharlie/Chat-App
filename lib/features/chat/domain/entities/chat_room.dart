class ChatRoom {
  final String roomId;
  final String lastMessage;
  final String lastSenderId;
  final DateTime lastMessageTime;
 const ChatRoom({
    required this.roomId, required this.lastMessage, required this.lastSenderId, required this.lastMessageTime
  });

}