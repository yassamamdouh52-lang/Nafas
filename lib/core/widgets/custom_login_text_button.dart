import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginTextRow extends StatelessWidget {
  const LoginTextRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Already a member? '),
        GestureDetector(
          onTap: () => print('Navigate to Log In'),
          child: Text(
            'Log In',
            style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
