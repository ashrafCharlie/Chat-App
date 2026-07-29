import 'package:chat_app/features/auth/presentation/widgets/my_textformfield.dart';
import 'package:flutter/material.dart';

class ResetPasswordBox extends StatelessWidget {
  final TextEditingController controller;
  final Function() onPressed;
  const ResetPasswordBox({super.key,required this.controller,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.purple[700],
      title: Text("Get Reset Link", style: TextStyle(color: Colors.white)),
      content: MyTextformfield(textEditingController: controller,hintText: "Enter Your Email",),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context) , child: Text("Cancel", style: TextStyle(color: Colors.white))),
        TextButton(onPressed: onPressed , child: Text("Send Reset Link", style: TextStyle(color: Colors.white))),
        
      ],
    );
  }
}
