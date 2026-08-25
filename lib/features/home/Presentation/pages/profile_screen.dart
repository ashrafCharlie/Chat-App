import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatelessWidget {
  final AppUser currentUser;
  const ProfileScreen({super.key,required this.currentUser});

  @override
  Widget build(BuildContext context) {
      String formattedTime = DateFormat(
          'dd MMM • hh:mm a',
        ).format(currentUser.createdAt);
     return Scaffold(
      backgroundColor: Colors.pink.shade50,
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Center(
          child: Column(
            children: [
              CircleAvatar(
                backgroundColor: Colors.deepOrangeAccent,
                 radius: 80,
                child: Text(currentUser.name[0].toUpperCase(),
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0,vertical: 20.0),
                child: Divider(
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 15.0,),
              Text("Name : ${currentUser.name}",style: TextStyle(
                fontSize: 25.0,
              ),),
              SizedBox(height: 15.0,),
              Text("Email : ${currentUser.email}",
              style: TextStyle(
                fontSize: 25.0,
              ),
              ),
             
              SizedBox(height: 80,),
              Text("Account created At $formattedTime")
            ],
          ),
        )),
    );
  }
}