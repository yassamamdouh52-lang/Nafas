import 'package:flutter/material.dart';
import 'package:nafa/core/constants/app_colors.dart';
import 'package:nafa/core/constants/app_images.dart';
import 'package:nafa/core/constants/app_strings.dart';
import 'package:nafa/core/widgets/custom_text.dart';
import 'package:nafa/features/presentation/screens/widget/phone_filed.dart';
import 'package:nafa/features/presentation/screens/widget/confirm%20_password_filed.dart';
import 'package:nafa/features/presentation/screens/widget/email_field.dart';
import 'package:nafa/features/presentation/screens/widget/name_filed.dart';
import 'package:nafa/features/presentation/screens/widget/password_field.dart';
import '../../../core/widgets/custom_elevated_button.dart';
import '../../../core/widgets/social_login_section.dart';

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
                Center(child: Image.asset(AppImages.register)),
                CustomText(text: AppStrings.register, color: AppColors.white),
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
                  text: AppStrings.register,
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
