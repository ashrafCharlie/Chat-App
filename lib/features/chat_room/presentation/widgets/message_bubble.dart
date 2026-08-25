import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/chat_room/domain/entities/message.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MessageBubble extends StatelessWidget {
  final List<Message> messageList;
  final AppUser currentUser;
  const MessageBubble({
    super.key,
    required this.messageList,
    required this.currentUser,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      reverse: true,
      itemCount: messageList.length,
      itemBuilder: (context, index) {
        final message = messageList[index];
        final isMe = message.senderId == currentUser.uid;
        String formattedTime = DateFormat(
          'dd MMM • hh:mm a',
        ).format(message.sendTime);
        return Align(
          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                //time
                Text(formattedTime,style: TextStyle(
                  fontSize: 10.0,
                ),),
                SizedBox(height: 8,),
                //message bubble
                Container(
                  padding: EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: isMe ? Colors.blueGrey[900] : Colors.blue[600],
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Text(
                    message.message,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
