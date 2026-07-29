import 'package:chat_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:chat_app/features/auth/data/datasources/auth_remote_data_sourceImpl.dart';
import 'package:chat_app/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:chat_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:chat_app/features/auth/presentation/widgets/switch_page.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:chat_app/features/home/Presentation/pages/home_screen.dart';
import 'package:chat_app/shared/mysnackbar.dart';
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
    final AuthRemoteDataSource remoteDataSource = AuthRemoteDataSourceimpl();
    final AuthRepo repo = AuthRepoImpl(remote: remoteDataSource);
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              AuthBloc(authRepo: repo)..add(CheckAuthStatusEvent()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: BlocConsumer<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthLoadingState) {
              return Scaffold(body: Center(child: CircularProgressIndicator()));
            }
            if (state is AuthenticateState) {
              return HomeScreen();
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
    );
  }
}
