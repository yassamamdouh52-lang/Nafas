import 'package:flutter/material.dart';
import 'package:nafa/core/constants/app_images.dart';
import 'package:nafa/core/constants/app_strings.dart';
import 'package:nafa/core/widgets/custom_text.dart';
import 'package:nafa/features/presentation/screens/widget/email_field.dart';
import 'package:nafa/features/presentation/screens/widget/password_field.dart';

import '../../../core/widgets/custom_elevated_button.dart';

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
                Image.asset(AppImages.nafas),
                const CustomText(text: AppStrings.login, color: Colors.white),
                const SizedBox(height: 40),
                EmailField(controller: emailController),
                const SizedBox(height: 20),
                PasswordField(controller: passwordController),
                SizedBox(height: 40),
                CustomElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      print('Good');
                    }
                  },
                  text: AppStrings.login,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
