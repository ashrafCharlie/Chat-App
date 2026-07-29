import 'package:flutter/material.dart';

void showSnacBar({required String text, required BuildContext context}) {
   ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(text)));
}
