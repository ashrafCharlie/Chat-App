import 'package:chat_app/features/auth/presentation/pages/signin_screen.dart';
import 'package:chat_app/features/auth/presentation/pages/signup_screen.dart';
import 'package:flutter/material.dart';

class SwitchPage extends StatefulWidget {
  const SwitchPage({super.key});

  @override
  State<SwitchPage> createState() => _SwitchPageState();
}

class _SwitchPageState extends State<SwitchPage> {
  bool isLoginPage = true;

  void tooglePage() {
    setState(() {
      isLoginPage = !isLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoginPage) {
      return SigninScreen(onChange:tooglePage);
    } else {
      return SignupScreen(onChange: tooglePage,);
    }
  }
}
