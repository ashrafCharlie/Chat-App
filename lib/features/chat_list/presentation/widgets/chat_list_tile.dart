import 'package:flutter/material.dart';

class ChatListTile extends StatelessWidget {
  final String userName;
  final String lastMessage;
  final DateTime lastMessageTime;

  const ChatListTile({super.key,required this.userName, required this.lastMessage, required this.lastMessageTime});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ListTile(
        tileColor: const Color.fromARGB(255, 147, 120, 129),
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
            Text(lastMessageTime.toString())
          ],
        ),
      ),
    );
  }
}