import 'package:chat_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:chat_app/features/home/Presentation/widgets/account_delete_dailog.dart';
import 'package:chat_app/features/home/Presentation/widgets/logout_dailog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("H o m e"),
        centerTitle: true,
        backgroundColor: Colors.grey,
        actions: [
          IconButton(
            onPressed: () => showDialog(
              context: context,
              builder: (context) => LogoutDailog(
                onPressed: () {
                  context.read<AuthBloc>().add(LogoutEvent());
                  Navigator.pop(context);
                },
              ),
            ),
            icon: Icon(Icons.logout, color: Colors.black, size: 30),
          ),
          IconButton(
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
            icon: Icon(Icons.delete),
          ),
          SizedBox(width: 15.0),
        ],
      ),
      backgroundColor: Colors.grey[900],
    );
  }
}
