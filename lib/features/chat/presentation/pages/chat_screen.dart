import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_list_bloc/chat_list_bloc_state.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_room_bloc/chat_room_bloc.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_room_bloc/chat_room_bloc_event.dart';
import 'package:chat_app/features/chat/presentation/blocs/chat_room_bloc/chat_room_bloc_state.dart';
import 'package:chat_app/features/chat/presentation/widgets/message_bubble.dart';
import 'package:chat_app/features/chat/presentation/widgets/message_textfield.dart';
import 'package:chat_app/shared/show_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatScreen extends StatefulWidget {
  final String roomId;
  final AppUser receiver;
  final AppUser currentUser;
  const ChatScreen({super.key, required this.receiver, required this.roomId,required this.currentUser});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController messageController = TextEditingController();
  @override
  void dispose() {
    super.dispose();
    messageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,

      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.grey[850],
        toolbarHeight: 80,
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.deepOrange,
              child: Text(
                widget.receiver.name[0].toUpperCase(),
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(width: 15),

            Text(
              widget.receiver.name,
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.call)),
          SizedBox(width: 10),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
          SizedBox(width: 15),
        ],
      ),
      body: BlocListener<ChatRoomBloc, ChatRoomBlocState>(
        listener: (context, state) {
          if (state is ChatRoomErrorState) {
            showSnacBar(text: state.errorMsg, context: context);
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                //messages
                Expanded(
                  child: BlocBuilder<ChatRoomBloc, ChatRoomBlocState>(
                    builder: (context, state) {
                      if (state is ChatListLoadingState) {
                        return Center(child: CircularProgressIndicator());
                      } else if (state is ChatRoomLoadedState) {
                        final messageList = state.messages;
                        if (messageList.isEmpty) {
                          return Center(
                            child: Text(
                              "Start Conversation....",
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
                              ),
                            ),
                          );
                        }
                        return MessageBubble(messageList: messageList,currentUser: widget.currentUser,);
                      } else if (state is ChatRoomErrorState) {
                        return Center(child: Text("Error : ${state.errorMsg}"));
                      }
                      return SizedBox();
                    },
                  ),
                ),

                //message send input box
                MessageTextfield(
                  messageController: messageController,
                  onPressed: () {
                    final message = messageController.text.trim();
                    if (message.isEmpty) return;
                    messageController.clear();

                    // ignore: avoid_single_cascade_in_expression_statements
                    context.read<ChatRoomBloc>()..add(
                      MessageSendEvent(
                        message: message,
                        receiverId: widget.receiver.uid,
                        roomId: widget.roomId,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
