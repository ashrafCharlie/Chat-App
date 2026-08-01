import 'package:flutter/material.dart';

class MessageTextfield extends StatelessWidget {
  final TextEditingController messageController;
  final Function()? onPressed;
  const MessageTextfield({
    super.key,
    required this.messageController,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.multiline,
      minLines: 1,
      maxLines: 3,
      style: TextStyle(color: Colors.white, fontSize: 18),
      controller: messageController,
      decoration: InputDecoration(
        hintText: "Type Something...",
        hintStyle: TextStyle(color: Colors.grey[350]),
        filled: true,
        fillColor: Colors.grey[700],
        border: OutlineInputBorder(borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.pink.shade50),
        ),
        suffix: IconButton(
          onPressed: onPressed,
          icon: Icon(Icons.send, color: Colors.blue),
        ),
      ),
    );
  }
}
