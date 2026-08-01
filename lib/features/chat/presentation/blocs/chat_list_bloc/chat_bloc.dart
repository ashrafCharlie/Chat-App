import 'package:chat_app/features/chat/domain/repository/chat_list_repo.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_list_bloc/chat_bloc_event.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_list_bloc/chat_bloc_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatBloc extends Bloc<ChatListBlocEvent, ChatListBlocState> {
  final ChatListRepo chatRepo;
  ChatBloc({required this.chatRepo}) : super(ChatListInitState()) {
    on<ChatListLoadEvent>((event, emit) async {
      emit(ChatListLoadingState());
     await emit.forEach(
        chatRepo.getAllUser(),
        onData: (data) {
          return ChatListLoadedState(chatList: data);
        },
        onError: (error, stackTrace) {
          return ChatListErrorState(errorMsg: error.toString());
        },
      );
    });
  }
}
