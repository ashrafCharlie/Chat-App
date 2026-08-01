import 'package:chat_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:chat_app/features/auth/presentation/widgets/google_signin_button.dart';
import 'package:chat_app/features/auth/presentation/widgets/my_button.dart';
import 'package:chat_app/features/auth/presentation/widgets/my_divider.dart';
import 'package:chat_app/features/auth/presentation/widgets/my_textformfield.dart';
import 'package:chat_app/features/auth/presentation/widgets/reset_password_box.dart';
import 'package:chat_app/shared/show_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SigninScreen extends StatefulWidget {
  final Function()? onChange;
  const SigninScreen({super.key, this.onChange});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController pwController = TextEditingController();
  final TextEditingController resetEmail = TextEditingController();
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[800],
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthErrorState) {
            showSnacBar(text: state.errorMsg, context: context);
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //icon
                    Icon(Icons.lock_person, size: 180, color: Colors.white),
                    SizedBox(height: 20),

                    //welcome Text
                    Text(
                      "Hey there, welcome back!",
                      style: TextStyle(color: Colors.white, fontSize: 35),
                    ),

                    SizedBox(height: 20),

                    //form
                    Form(
                      child: Column(
                        children: [
                          //email field
                          MyTextformfield(
                            prefixIcon: Icon(Icons.email, color: Colors.white),
                            textEditingController: emailController,
                            hintText: "Enter Your Email",
                          ),

                          //password field
                          MyTextformfield(
                            prefixIcon: Icon(Icons.key, color: Colors.white),
                            textEditingController: pwController,
                            hintText: "Enter Password",
                            obscureText: true,
                          ),

                          //forget password
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => showDialog(
                                context: context,
                                builder: (context) => ResetPasswordBox(
                                  controller: resetEmail,
                                  onPressed: () {
                                    final email = resetEmail.text.trim();
                                    if (email.isEmpty) {
                                      return showSnacBar(
                                        text: "Enter An email",
                                        context: context,
                                      );
                                    }
                                    context.read<AuthBloc>().add(
                                      ResetAccountEvent(email: email),
                                    );
                                    Navigator.pop(context);
                                  },
                                ),
                              ),
                              child: Text(
                                "Forget Password?",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ),

                          //Login Button
                          MyButton(
                            buttonText: "Login",
                            onTap: () {
                              final email = emailController.text.trim();
                              final password = pwController.text.trim();
                              if (email.isNotEmpty && password.isNotEmpty) {
                                context.read<AuthBloc>().add(
                                  SignInEvent(email: email, password: password),
                                );
                              } else {
                                showSnacBar(
                                  text: "Fields Can't be empty!",
                                  context: context,
                                );
                              }
                            },
                          ),

                          SizedBox(height: 10),

                          //Don't Have any Account ? Signup
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don't have any Account?",
                                style: TextStyle(
                                  color: Colors.blueGrey,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(width: 5),
                              GestureDetector(
                                onTap: widget.onChange,
                                child: Text(
                                  "Register",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          //devider
                          MyDivider(),
                          //continue with Google
                          GoogleSigninButton(
                            onTap: () {
                              context.read<AuthBloc>().add(SignInWithGoolge());
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
