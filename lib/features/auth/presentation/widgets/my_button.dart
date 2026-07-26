import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String buttonText;
  final Function()? onTap;
  const MyButton({super.key,required this.buttonText, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.0,vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
         color: Colors.white
        ),
        child: Text(buttonText,style: TextStyle(
          color: Colors.purple,
          fontSize: 25,
          fontWeight: FontWeight.bold
        ),),
        ),
    );
  }
}
