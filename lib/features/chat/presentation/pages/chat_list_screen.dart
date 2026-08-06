import 'package:chat_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:chat_app/features/auth/presentation/widgets/my_textformfield.dart';
import 'package:chat_app/features/chat/domain/repository/chat_room_repo.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_list_bloc/chat_list_bloc.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_list_bloc/chat_list_bloc_state.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_room_bloc/chat_room_bloc.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_room_bloc/chat_room_bloc_event.dart';
import 'package:chat_app/features/chat/presentation/pages/chat_screen.dart';
import 'package:chat_app/features/chat/presentation/utils/chat_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      body: Padding(
        padding: EdgeInsets.all(15.0),
        child: Center(
          child: Column(
            children: [
              //search box
              MyTextformfield(
                textEditingController: searchTextController,
                hintText: "Search User...",
                prefixIcon: Icon(Icons.search, size: 30, color: Colors.white),
              ),

              SizedBox(height: 10),

              //userlist
              Expanded(
                child: BlocBuilder<ChatListBloc, ChatListBlocState>(
                  builder: (context, state) {
                    if (state is ChatListLoadingState) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state is ChatListLoadedState) {
                      final usersList = state.chatList;
                      if (usersList.isEmpty) {
                        return Center(child: Text("No user found!"));
                      }
                      return ListView.builder(
                        itemCount: usersList.length,
                        itemBuilder: (context, index) {
                          final user = usersList[index];
                          return Padding(
                            padding: const EdgeInsets.all(4),
                            child: ListTile(
                              onTap: () async {
                                final authrepo = context.read<AuthRepo>();
                                final getCurrentUser = await authrepo
                                    .getCurrentUser();
                                final String roomId = ChatUtils.generateRoomId(
                                  getCurrentUser!.uid,
                                  user.uid,
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => BlocProvider(
                                      create: (context) => ChatRoomBloc(
                                        chatRoomRepo: context
                                            .read<ChatRoomRepo>(),
                                        authRepo: authrepo,
                                      )..add(MessageFetchEvent(roomId: roomId)),
                                      child: ChatScreen(
                                        currentUser: getCurrentUser,
                                        roomId: roomId,
                                        receiver: user,
                                      ),
                                    ),
                                  ),
                                );
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(
                                  12.0,
                                ),
                              ),
                              tileColor: Colors.blueGrey[800],
                              contentPadding: EdgeInsets.all(10),
                              leading: CircleAvatar(
                                backgroundColor: Colors.deepOrange,
                                child: Text(
                                  user.name[0].toUpperCase(),
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              title: Text(
                                user.name,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    } else if (state is ChatListErrorState) {
                      return Center(child: Text(state.errorMsg));
                    } else {
                      return Center(child: Text("Some Error Occured!"));
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
