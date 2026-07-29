import 'package:chat_app/core/const.dart';
import 'package:flutter/material.dart';

class AccountDeleteDailog extends StatelessWidget {
  final  Function() onPressed;
  const AccountDeleteDailog({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.purple[800],
      title: Text("Are Your Sure?", style: kDailogTextStyle),
      content: Text("This Account Will be delete Permanently!",style: kDailogTextStyle,),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel', style: kDailogTextStyle),
        ),
        TextButton(
          onPressed:onPressed,
          child: Text('Delete',
           style: kDailogTextStyle,
           ),
        ),
      ],
    );
  }
}
