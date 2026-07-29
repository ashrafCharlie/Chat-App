import 'package:chat_app/core/const.dart';
import 'package:flutter/material.dart';

class LogoutDailog extends StatelessWidget {
  final  Function() onPressed;
  const LogoutDailog({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.purple[800],
      title: Text("Do you want to Logout?", style: kDailogTextStyle),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel', style: kDailogTextStyle),
        ),
        TextButton(
          onPressed:onPressed,
          child: Text('Logout', style: kDailogTextStyle),
        ),
      ],
    );
  }
}
