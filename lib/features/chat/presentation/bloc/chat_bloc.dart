import 'package:chat_app/features/chat/domain/repository/chat_repo.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat_bloc_event.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat_bloc_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatBloc extends Bloc<ChatBlocEvent, ChatBlocState> {
  final ChatRepo chatRepo;
  ChatBloc({required this.chatRepo}) : super(ChatInitState()) {
    on<ChatListLoadEvent>((event, emit) async {
      emit(ChatLoadingState());
     await emit.forEach(
        chatRepo.getAllUser(),
        onData: (data) {
          return ChatLoadedState(chatList: data);
        },
        onError: (error, stackTrace) {
          return ChatErrorState(errorMsg: error.toString());
        },
      );
    });
  }
}
