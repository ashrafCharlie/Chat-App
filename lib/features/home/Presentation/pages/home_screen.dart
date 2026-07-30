import 'package:chat_app/features/home/Presentation/pages/chat_screen.dart';
import 'package:chat_app/features/home/Presentation/pages/profile_screen.dart';
import 'package:chat_app/features/home/Presentation/pages/setting_screen.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _screenNum = 0;
  List<Widget> screens = [ChatScreen(), ProfileScreen(), SettingScreen()];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: screens[_screenNum],
        backgroundColor: Colors.pink[50],
        bottomNavigationBar: CurvedNavigationBar(
          buttonBackgroundColor: Colors.purple.shade300,
          backgroundColor: Colors.pink.shade50,
          color: Colors.purple.shade300,
          animationDuration: Duration(milliseconds: 300),
          items: [
            Icon(Icons.chat_bubble_outline_rounded, size: 25),
            Icon(Icons.person_outlined, size: 25),
            Icon(Icons.settings_outlined, size: 25),
          ],
          onTap: (value) {
            setState(() {
              _screenNum = value;
            });
          },
        ),
      
      ),
    );
  }
}
