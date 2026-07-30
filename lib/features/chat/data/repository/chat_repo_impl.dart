import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/chat/data/datasource/chat_remote_data_source.dart';
import 'package:chat_app/features/chat/data/datasource/chat_remote_data_source_impl.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repo.dart';

class ChatRepoImpl implements ChatRepo {
  final ChatRemoteDataSource  remote;
  const ChatRepoImpl({required this.remote});
  @override
  Stream<List<AppUser>> getAllUser() {
    return remote.getAlluser();
  }
}
