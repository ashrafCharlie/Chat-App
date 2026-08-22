import 'package:chat_app/features/auth/domain/entities/app_user.dart';
import 'package:chat_app/features/chat_room/presentation/pages/chat_room_route.dart';
import 'package:chat_app/features/chat_room/presentation/pages/chat_room_screen.dart';
import 'package:chat_app/features/chat_room/presentation/utils/chat_utils.dart';
import 'package:chat_app/features/users/presentation/cubit/user_list_cubit.dart';
import 'package:chat_app/features/users/presentation/cubit/user_list_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class UsersList extends StatefulWidget {
  final AppUser currentUser;
  const UsersList({super.key, required this.currentUser});


  @override
  State<UsersList> createState() => _UsersListState();
}

class _UsersListState extends State<UsersList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 166, 95, 179),
        title: Text("Users",),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Center(
          child: BlocBuilder<UserListCubit,UserListCubitState>(
            builder: (context, state) {
            if(state is UserListLoadingState){
              return Center(child: CircularProgressIndicator(),);
            }
            if(state is UserListLoadedState){
              final userList = state.users;
              if(userList.isEmpty){
                return Center(
                  child: Text("No user Found yet!"),
                );
              }
              return ListView.builder(
                itemCount: userList.length,
                itemBuilder: (context, index) {
                  final user = userList[index];
                  final roomId = ChatUtils.generateRoomId(widget.currentUser.uid, user.uid);
                  return ListTile(
                    onTap: () => Navigator.push(context,
                     MaterialPageRoute(
                      builder: (context) => ChatRoomRoute(
                        selectedUser: user, roomId: roomId, currentUser: widget.currentUser),)),
                    leading: CircleAvatar(
                      backgroundColor: Colors.deepOrangeAccent,
                      child: Text(user.name[0].toUpperCase()),
                    ),
                    title: Text(user.name),
                  );
                },
                );
            }
            if(state is UserListErrorState){
              return Center(child: Text("Error is : ${state.errorMsg}"),);
            }
            return Center(child: Text("Some error Occured "),);
          },),
        ),
      ),
    );
  }
}