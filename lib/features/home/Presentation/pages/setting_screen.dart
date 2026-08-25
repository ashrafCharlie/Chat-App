import 'package:chat_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:chat_app/features/home/Presentation/widgets/account_delete_dailog.dart';
import 'package:chat_app/features/home/Presentation/widgets/logout_dailog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 70,
        title: Text(
          "Settings",
          style: TextStyle(
            fontSize: 35,
            color: Colors.grey[850],
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.grey[350],
      ),
      backgroundColor: Colors.pink.shade50,
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton.icon(
              onPressed: () => showDialog(
                context: context,
                builder: (context) => LogoutDailog(
                  onPressed: () {
                    context.read<AuthBloc>().add(LogoutEvent());
                    Navigator.pop(context);
                  },
                ),
              ),
              icon: Icon(Icons.logout, color: Colors.black, size: 20),
              label: Text("Logout here", style: TextStyle(fontSize: 20,color: Colors.black)),
            ),
           
           Padding(
             padding: const EdgeInsets.only(left:15.0,right: 200,top: 10,bottom: 10),
             child: Divider(
              color: Colors.grey,
             ),
           ),
        
            TextButton.icon(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AccountDeleteDailog(
                    onPressed: () {
                      context.read<AuthBloc>().add(AccoutDeleteEvent());
                      Navigator.pop(context);
                    },
                  ),
                );
              },
              icon: Icon(
                Icons.delete,
                 color: Colors.black, size: 20,
              ),
              label: Text(
                "Delete Account Here",
              style: TextStyle(
                fontSize: 20,
                color: Colors.black
                ),
              ),
            ),
            SizedBox(width: 15.0),
          ],
        ),
      ),
    );
  }
}
