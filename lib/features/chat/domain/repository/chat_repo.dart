import 'package:chat_app/features/auth/domain/entities/app_user.dart';

abstract class ChatRepo {
  Stream<List<AppUser>> getAllUser();
}
