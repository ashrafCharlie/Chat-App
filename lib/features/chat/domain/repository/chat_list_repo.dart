import 'package:chat_app/features/auth/domain/entities/app_user.dart';

abstract class ChatListRepo {
  Stream<List<AppUser>> getAllUser();
}
