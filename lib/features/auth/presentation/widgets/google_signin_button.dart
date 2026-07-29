import 'package:flutter/material.dart';

class GoogleSigninButton extends StatelessWidget {
  final Function()? onTap;
  const GoogleSigninButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8),
        margin: EdgeInsets.symmetric(horizontal: 20.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.0),
             color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 50,
              width: 50,
              child: Image.asset('google.png', fit: BoxFit.fill),
            ),
            SizedBox(width: 8),
            Text(
              "Continue with Google",
              style: TextStyle(
                color: const Color.fromARGB(255, 134, 24, 154),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
