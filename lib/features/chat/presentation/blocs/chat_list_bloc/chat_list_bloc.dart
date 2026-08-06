import 'package:chat_app/features/chat/domain/repository/chat_list_repo.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_list_bloc/chat_list_bloc_event.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_list_bloc/chat_list_bloc_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatListBloc extends Bloc<ChatListBlocEvent, ChatListBlocState> {
  final ChatListRepo chatListRepo;
  ChatListBloc({required this.chatListRepo}) : super(ChatListInitState()) {

    //chatlist 
    on<ChatListLoadEvent>((event, emit) async {
      emit(ChatListLoadingState());
     await emit.forEach(
        chatListRepo.getAllUser(),
        onData: (data) {
          return ChatListLoadedState(chatList: data);
        },
        onError: (error, stackTrace) {
          return ChatListErrorState(errorMsg: error.toString());
        },
      );
    });


  //chatroominfo 
  on<ChatRoomInfoEvent>((event, emit) async {
    emit(ChatRoomInfoLoadingState());
   
    await  emit.forEach(
      chatListRepo.fetchChatRoomInfo(event.roomId), 
    onData: (data){
      return ChatRoomInfoLoadedState(chatRoomInfo: data );
    },
    onError: (error, stackTrace) {
      return ChatRoomInfoErrorState(errorMsg: error.toString());
    },
    );
    
  },);
  }
}
