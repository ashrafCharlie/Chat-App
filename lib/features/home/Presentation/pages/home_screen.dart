
import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:chat_app/features/chat_list/domain/repository/chat_list_repo.dart';
import 'package:chat_app/features/chat_list/presentation/bloc/cha_list_bloc.dart';
import 'package:chat_app/features/chat_list/presentation/pages/chat_list_screen.dart';
import 'package:chat_app/features/home/Presentation/pages/profile_screen.dart';
import 'package:chat_app/features/home/Presentation/pages/setting_screen.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  final AuthRepo authRepo;
  const HomeScreen({super.key,required this.authRepo});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _screenNum = 0;
   AppUser?  currentUser;

   void _getcurrentUser() async {
  currentUser = await widget.authRepo.getCurrentUser();
  setState(() {});
 }


 
  @override
  void initState() {
    super.initState();
    _getcurrentUser();
    
  }
  @override
  Widget build(BuildContext context) {
    if(currentUser == null){
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
     final List  screens = [
      BlocProvider(
        create: (context) => ChatListBloc(chatListRepo: context.read<ChatListRepo>()),
        child: ChatListScreen(currentUser:currentUser! ,)),
      ProfileScreen(currentUser: currentUser!,),
      SettingScreen(),
    ];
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
