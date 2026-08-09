class ChatUtils {
  static String generateRoomId(String sendUid, String receiverUid) {
    final ids = [sendUid, receiverUid];
    ids.sort();
    final roomId = ids.join('_');
    return roomId;
  }
}
