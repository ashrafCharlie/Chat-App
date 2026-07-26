import 'package:flutter/material.dart';

class GoogleSigninButton extends StatelessWidget {
  final Function()? onTap;
  const GoogleSigninButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 60,
              width: 60,
              child: Image.asset('google.png', fit: BoxFit.fill),
            ),
            SizedBox(width: 8),
            Text(
              "Continue with Goolge",
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
