import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/chat_list/presentation/bloc/cha_list_bloc.dart';
import 'package:chat_app/features/chat_list/presentation/bloc/chat_list_bloc_event.dart';
import 'package:chat_app/features/chat_list/presentation/bloc/chat_list_bloc_state.dart';
import 'package:chat_app/features/chat_list/presentation/widgets/chat_list_tile.dart';
import 'package:chat_app/features/chat_room/presentation/utils/chat_room_route.dart';
import 'package:chat_app/features/users/domain/repository/userlist_repo.dart';
import 'package:chat_app/features/users/presentation/cubit/user_list_cubit.dart';
import 'package:chat_app/features/users/presentation/pages/users_list_screen.dart';
import 'package:chat_app/shared/show_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatListScreen extends StatefulWidget {
  final AppUser currentUser;
  const ChatListScreen({super.key,required this.currentUser});

  @override
  State<ChatListScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatListScreen> {
  final TextEditingController searchTextController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    searchTextController.dispose();
  }

 @override
  initState() {
  super.initState();

  context.read<ChatListBloc>().add(
    ChatListLoadEvent(
      currentUserId: widget.currentUser.uid,
    ),
  );
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Chats",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.purple.shade200,
      ),
      floatingActionButton:GestureDetector(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder:(context) => BlocProvider(
            create: (context) => UserListCubit(userlistRepo: context.read<UserlistRepo>())..fetchAllUser(widget.currentUser.uid),
            child: UsersList(currentUser:widget.currentUser ,)), ));
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(15.0)
          ), 
          padding: EdgeInsets.all(10.0),
          child: Text("Start A New Chat",style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),),
        ),
      ),
      backgroundColor: Colors.pink.shade50,
      body: Padding(
        padding: EdgeInsets.all(15.0),
        child: Center(
          child: Column(
            children: [
              
              SizedBox(height: 10),

              //userlist
              Expanded(
                child: BlocConsumer<ChatListBloc,ChatListBlocState>(
                  builder:(context, state) {
                    if(state is ChatListLoadingState){
                      return Center( child: CircularProgressIndicator(),);
                    }else if(state is ChatListLoadedState){
                      final chatlist = state.chatrooms;
                      if(chatlist.isEmpty){
                        return Center(
                          child: Text("No conversation Found!"),
                        );
                      }
                      return ListView.builder(
                        itemCount: chatlist.length,
                        itemBuilder: (context, index) {
                    final chat = chatlist[index];

                    final otherUserId = chat.participants.firstWhere(
                      (id) => id != widget.currentUser.uid,
                    );

                    return FutureBuilder(
                      future: context.read<UserlistRepo>().getUserById(otherUserId),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const ListTile(
                            title: Text("Loading..."),
                          );
                        }
                        final otherUser = snapshot.data;

                        if (otherUser == null) {
                          return Center(child: Text("Some Error Occured"),);
                        }

                        return ChatListTile(
                          onTap: () async {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ChatRoomRoute(
                                  roomId: chat.roomId,
                                  currentUser: widget.currentUser,
                                  selectedUser: otherUser,
                                ),
                              ),
                            );
                          },
                          userName: otherUser.name,
                          lastMessage: chat.lastMessage,
                          lastMessageTime: chat.lastMessageTime,
                        );
                       },
                      );
                    },
                  );
                    }else{
                      return Center(child: Text("Some error occured"),);
                    }
                  } , 
                  listener: (context, state) {
                    if(state is ChatListErrorState){
                      showSnacBar(text: state.errorMsg, context: context);
                    }
                  },),
              )
             
            ],
          ),
        ),
      ),
    );
  }
}
