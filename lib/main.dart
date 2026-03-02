import 'package:flutter/material.dart';
import 'package:nafa/pages/login_screen.dart';
import 'package:nafa/pages/onboarding_screen.dart';
import 'package:nafa/pages/register_user_screen.dart';

void main() {
  runApp(const nafas());
}

class nafas extends StatelessWidget {
  const nafas({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

debugShowCheckedModeBanner: false,
      home: RegisterUserScreen(),   );}}