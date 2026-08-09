import 'package:chat_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:chat_app/features/chat_room/domain/entities/message.dart';
import 'package:chat_app/features/chat_room/domain/repository/chat_room_repo.dart';
import 'package:chat_app/features/chat_room/presentation/blocs/chat_room_bloc/chat_room_bloc_event.dart';
import 'package:chat_app/features/chat_room/presentation/blocs/chat_room_bloc/chat_room_bloc_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatRoomBloc extends Bloc<ChatRoomBlocEvent, ChatRoomBlocState> {
  final ChatRoomRepo chatRoomRepo;
  final AuthRepo authRepo;
  ChatRoomBloc({required this.chatRoomRepo, required this.authRepo})
    : super(ChatRoomInitState()) {
    //send message to db
    on<MessageSendEvent>((event, emit) async {
      try {
        final currentUser = await authRepo.getCurrentUser();
        if (currentUser == null) {
          emit(ChatRoomErrorState(errorMsg: "User not found"));
          return;
        }
        await chatRoomRepo.sendMessage(
          Message(
            message: event.message,
            senderId: currentUser.uid,
            receiverId: event.receiverId,
            roomId: event.roomId,
            sendTime: DateTime.now(),
          ),
        );
      } catch (e) {
        emit(ChatRoomErrorState(errorMsg: e.toString()));
      }
    });

    //fetch messages
    on<MessageFetchEvent>((event, emit) async {
      emit(ChatRoomLoadingState());
      try {
        await emit.forEach(
          chatRoomRepo.fetchMessages(event.roomId),
          onData: ((messages) {
            return ChatRoomLoadedState(messages: messages);
          }),
          onError: (error, stackTrace) => ChatRoomErrorState(errorMsg: error.toString()),
        );
      } catch (e) {
        emit(ChatRoomErrorState(errorMsg: e.toString()));
      }
    });
  }
}
