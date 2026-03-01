import 'package:flutter/material.dart';
import 'package:nafa/core/widgets/email_field.dart';
import 'package:nafa/core/widgets/password_field.dart';
import '../core/widgets/custom_ElevatedButton.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset("assets/images/nafa.png"),
                Text("Login", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),),
                const SizedBox(height: 40),
                EmailField(controller: emailController),
                const SizedBox(height: 20),
                PasswordField(controller: passwordController),
                SizedBox(height: 40),
                CustomElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {print('Good');}
                    },
                  text: 'Login',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
