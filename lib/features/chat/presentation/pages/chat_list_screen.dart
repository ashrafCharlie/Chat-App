import 'package:chat_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:chat_app/features/auth/presentation/widgets/my_textformfield.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat_bloc_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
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
                child: BlocBuilder<ChatBloc, ChatBlocState>(
                  builder: (context, state) {
                    if (state is ChatLoadingState) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state is ChatLoadedState) {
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
                              onTap: () {},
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
                    } else if (state is ChatErrorState) {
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
