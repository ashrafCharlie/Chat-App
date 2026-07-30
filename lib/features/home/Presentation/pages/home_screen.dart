import 'package:chat_app/features/chat/data/repository/chat_repo_impl.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repo.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat_bloc_event.dart';
import 'package:chat_app/features/chat/presentation/pages/chat_list_screen.dart';
import 'package:chat_app/features/home/Presentation/pages/profile_screen.dart';
import 'package:chat_app/features/home/Presentation/pages/setting_screen.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  final ChatRepo chatRepo;
  const HomeScreen({super.key, required this.chatRepo});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _screenNum = 0;
 late final List<Widget> screens;
  @override
  void initState() {
    super.initState();
     screens = [
      BlocProvider(
        create: (context) => ChatBloc(chatRepo: widget.chatRepo)..add(ChatListLoadEvent()),
        child: ChatScreen(),
      ),
      ProfileScreen(),
      SettingScreen(),
    ];
  }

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
