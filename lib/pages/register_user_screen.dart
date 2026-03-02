import 'package:flutter/material.dart';
import 'package:nafa/core/widgets/phone_filed.dart';
import 'package:nafa/core/widgets/confirm%20_password_filed.dart';
import 'package:nafa/core/widgets/email_field.dart';
import 'package:nafa/core/widgets/name_filed.dart';
import 'package:nafa/core/widgets/password_field.dart';
import '../core/widgets/custom_ElevatedButton.dart';
import '../core/widgets/social_login_section.dart';

class RegisterUserScreen extends StatefulWidget {
  const RegisterUserScreen({super.key});

  @override
  State<RegisterUserScreen> createState() => _RegisterUserScreen();
}
class _RegisterUserScreen extends State<RegisterUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordField=TextEditingController();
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
                Center(child: Image.asset("assets/images/user.png")),
                Text("Register", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),),
                const SizedBox(height: 13),
                NameFiled(),
                const SizedBox(height: 13),
                EmailField(controller: emailController),
                const SizedBox(height: 13),
                PhoneFiled(),
                const SizedBox(height: 13),
                PasswordField(controller: passwordController),
                const SizedBox(height: 13),
                ConfirmPasswordField(passwordController: passwordController, confirmController:confirmPasswordField ),
                SizedBox(height: 13),
                CustomElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) { print('Passwords match!');}
                  },
                  text: 'Register',
                ),
                SocialLoginSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
