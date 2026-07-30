import 'package:chat_app/features/auth/data/models/app_user_model.dart';

abstract class ChatRemoteDataSource {
  Stream<List<AppUserModel>> getAlluser();
}
