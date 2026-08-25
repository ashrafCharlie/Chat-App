import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ChatListTile extends StatelessWidget {
  final String userName;
  final String lastMessage;
  final DateTime? lastMessageTime;
  final  void Function()? onTap;

  const ChatListTile({super.key,required this.userName, required this.lastMessage, required this.lastMessageTime, this.onTap});

  @override
  Widget build(BuildContext context) {
        String formattedTime = lastMessageTime != null
                              ? DateFormat(
                                  ' hh:mm a, dd MMM',
                                ).format(lastMessageTime!)
                              : "just now";
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: Colors.deepOrangeAccent,
          child: Text(userName[0].toUpperCase(),style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),),
        ),
        title: Text(userName),
        subtitle: Row(
          children: [
            Text(lastMessage),
            SizedBox(width: 20.0,),
            Text(formattedTime)
          ],
        ),
      ),
    );
  }
}