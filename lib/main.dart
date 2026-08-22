import 'package:chat_app/features/auth/data/datasources/auth_remote_data_sourceimpl.dart';
import 'package:chat_app/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:chat_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:chat_app/features/auth/presentation/widgets/switch_page.dart';
import 'package:chat_app/features/chat_list/data/data_source/chatlist_remote_data_source_impl.dart';
import 'package:chat_app/features/chat_list/data/repository/chat_list_repo_impl.dart';
import 'package:chat_app/features/chat_list/domain/repository/chat_list_repo.dart';
import 'package:chat_app/features/chat_room/data/datasource/chat_room_data_source/chat_room_remote_datarsource_impl.dart';
import 'package:chat_app/features/chat_room/data/repository/chat_room_repo_impl.dart';
import 'package:chat_app/features/chat_room/domain/repository/chat_room_repo.dart';
import 'package:chat_app/features/users/data/datasource/userlist_remote_datasource_impl.dart';
import 'package:chat_app/features/users/data/repository/userlist_repo_impl.dart';
import 'package:chat_app/features/users/domain/repository/userlist_repo.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:chat_app/features/home/Presentation/pages/home_screen.dart';
import 'package:chat_app/shared/show_snackbar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        //auth dependency inject
        RepositoryProvider<AuthRepo>(create: (context) => AuthRepoImpl(remote: AuthRemoteDataSourceimpl())),

        //chatlist  dependency inject
        RepositoryProvider<ChatListRepo>(create: (context) => ChatListRepoImpl(remote: ChatlistRemoteDataSourceImpl()),),

        //user list dependency inject 
        RepositoryProvider<UserlistRepo>(create: (context) => UserlistRepoImpl(remote: UserlistRemoteDatasourceImpl()), ),
        //chat room dependency inject
        RepositoryProvider<ChatRoomRepo>(create: (context) => ChatRoomRepoImpl(remote: ChatRoomRemoteImpl()) ,)
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                AuthBloc(authRepo: context.read<AuthRepo>()  )..add(CheckAuthStatusEvent()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: BlocConsumer<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is AuthLoadingState) {
                return Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }
              if (state is AuthenticateState) {
                return HomeScreen(authRepo: context.read<AuthRepo>(),);
              } else {
                return SwitchPage();
              }
            },
            listener: (context, state) {
              if (state is AuthErrorState) {
                showSnacBar(text: state.errorMsg, context: context);
              }
            },
          ),
        ),
      ),
    );
  }
}
