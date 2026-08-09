import 'package:chat_app/features/chat_list/domain/repository/chat_list_repo.dart';
import 'package:chat_app/features/chat_list/presentation/bloc/chat_list_bloc_event.dart';
import 'package:chat_app/features/chat_list/presentation/bloc/chat_list_bloc_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatListBloc extends Bloc<ChatListBlocEvent,ChatListBlocState>{
  final ChatListRepo chatListRepo;
  ChatListBloc({
    required this.chatListRepo,
  }):super(ChatListinitState()){
    on<ChatListLoadEvent>((event, emit) async {
      emit(ChatListLoadingState());
    await  emit.forEach(  
        chatListRepo.fetchChatRooms(event.currentUserId),
       onData:(data)=> ChatListLoadedState(chatrooms: data),
       onError: (error, stackTrace) => ChatListErrorState(errorMsg: error.toString()),
       );
    },);
  }
}