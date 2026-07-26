import 'package:flutter/material.dart';

class MyDivider extends StatelessWidget {
  const MyDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15.0),
      child: Row(
        children: [
          Expanded(child: Divider(color: Colors.blueGrey, height: 1, thickness: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Text('or',style: TextStyle(
              color: Colors.blueGrey
            ),),
          ),
          Expanded(child: Divider(color: Colors.blueGrey, height: 1, thickness: 1)),
        ],
      ),
    );
  }
}
