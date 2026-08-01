import 'package:chat_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:chat_app/features/auth/presentation/widgets/google_signin_button.dart';
import 'package:chat_app/features/auth/presentation/widgets/my_button.dart';
import 'package:chat_app/features/auth/presentation/widgets/my_divider.dart';
import 'package:chat_app/features/auth/presentation/widgets/my_textformfield.dart';
import 'package:chat_app/shared/show_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupScreen extends StatefulWidget {
  final Function()? onChange;
  const SignupScreen({super.key, this.onChange});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPwController.dispose();
  }

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPwController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[800],
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthErrorState) {
            showSnacBar(text: state.errorMsg, context: context);
          } else if (state is AuthenticateState) {
            showSnacBar(text: "succesful", context: context);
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
                    Icon(Icons.account_box, size: 180, color: Colors.white),
                    SizedBox(height: 20),

                    //welcome Text
                    Text(
                      "Hello, let's start ",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 35,
                        letterSpacing: 2.5,
                      ),
                    ),

                    SizedBox(height: 20),

                    //form
                    Form(
                      child: Column(
                        children: [
                          //name field
                          MyTextformfield(
                            textEditingController: nameController,
                            prefixIcon: Icon(Icons.person, color: Colors.white),
                            hintText: "Enter Your name",
                          ),
                          //email field
                          MyTextformfield(
                            prefixIcon: Icon(Icons.email, color: Colors.white),
                            textEditingController: emailController,
                            hintText: "Enter An Email",
                          ),

                          //password field
                          MyTextformfield(
                            prefixIcon: Icon(Icons.key, color: Colors.white),
                            textEditingController: passwordController,
                            hintText: "Enter a password",
                            obscureText: true,
                          ),
                          //password field
                          MyTextformfield(
                            prefixIcon: Icon(
                              Icons.password,
                              color: Colors.white,
                            ),
                            textEditingController: confirmPwController,
                            hintText: "Confirm  password",
                            obscureText: true,
                          ),
                          SizedBox(height: 15),
                          //Login Button
                          MyButton(
                            buttonText: "Create Account",
                            onTap: () {
                              final email = emailController.text.trim();
                              final name = nameController.text.trim();
                              final password = passwordController.text.trim();
                              final confirmPass = confirmPwController.text
                                  .trim();

                              if (email.isNotEmpty &&
                                  name.isNotEmpty &&
                                  password.isNotEmpty &&
                                  confirmPass.isNotEmpty) {
                                if (password == confirmPass) {
                                  context.read<AuthBloc>().add(
                                    SignUpEvent(
                                      name: name,
                                      email: email,
                                      password: password,
                                    ),
                                  );
                                } else {
                                  showSnacBar(
                                    text: "Password not match",
                                    context: context,
                                  );
                                }
                              } else {
                                showSnacBar(
                                  text: "Field empty...",
                                  context: context,
                                );
                              }
                            },
                          ),
                          SizedBox(height: 15),
                          //Don't Have any Account ? Signup
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Already have an Account?",
                                style: TextStyle(
                                  color: Colors.blueGrey,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(width: 5),
                              GestureDetector(
                                onTap: widget.onChange,
                                child: Text(
                                  "Login",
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
