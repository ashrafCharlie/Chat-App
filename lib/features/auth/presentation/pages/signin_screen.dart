import 'package:chat_app/features/auth/presentation/widgets/google_signin_button.dart';
import 'package:chat_app/features/auth/presentation/widgets/my_button.dart';
import 'package:chat_app/features/auth/presentation/widgets/my_divider.dart';
import 'package:chat_app/features/auth/presentation/widgets/my_textformfield.dart';
import 'package:flutter/material.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final TextEditingController textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[800],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //icon
                  Icon(Icons.chat_sharp, size: 150, color: Colors.white),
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
                          textEditingController: textEditingController,
                          hintText: "Enter Your Email",
                        ),

                        //password field
                        MyTextformfield(
                          prefixIcon: Icon(Icons.key, color: Colors.white),
                          textEditingController: textEditingController,
                          hintText: "Enter Password",
                          obscureText: true,
                        ),
                        //forget password
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              debugPrint("forget password clicked");
                            },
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
                        MyButton(buttonText: "Login"),

                        SizedBox(height: 10),

                        //Don't Have any Account ? Signup
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have any Account?",
                              style: TextStyle(color: Colors.blueGrey,fontSize: 16),
                            ),
                            SizedBox(width: 5),
                            GestureDetector(
                              onTap: () {
                                print("register clicked");
                              },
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
                          onTap: () => print("continue with google"),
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
    );
  }
}
