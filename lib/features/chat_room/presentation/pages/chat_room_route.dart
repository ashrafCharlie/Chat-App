import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:chat_app/features/chat_room/domain/repository/chat_room_repo.dart';
import 'package:chat_app/features/chat_room/presentation/blocs/chat_room_bloc/chat_room_bloc.dart';
import 'package:chat_app/features/chat_room/presentation/pages/chat_room_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatRoomRoute extends StatelessWidget {
    final String roomId;
  final AppUser currentUser;
  final AppUser selectedUser;
 const ChatRoomRoute({
    super.key,
    required this.roomId,
    required this.currentUser,
    required this.selectedUser,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => ChatRoomBloc(
      chatRoomRepo:context.read<ChatRoomRepo>() , 
      authRepo: context.read<AuthRepo>()),
      child: ChatScreen(receiver: selectedUser, roomId: roomId, currentUser: currentUser),
      ) ;
  }
}