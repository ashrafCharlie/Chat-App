import 'package:flutter/material.dart';

class MyTextformfield extends StatelessWidget {
  final TextEditingController textEditingController;
  final bool obscureText;
  final String? hintText;
  final Widget? prefixIcon;
  const MyTextformfield({
    super.key,
    required this.textEditingController,
    this.hintText,
    this.obscureText = false,
    this.prefixIcon,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(15.0),
      child: TextFormField(
        controller: textEditingController,
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 18.0
        ),
        obscureText: obscureText,
        decoration: InputDecoration(
          prefixIcon: prefixIcon,
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.white),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.purple[300],
        ),
      ),
    );
  }
}
