import 'package:flutter/material.dart';
import '../../../../core/widgets/custom_form_field.dart';
class ConfirmPasswordField extends StatefulWidget {
  final TextEditingController passwordController;
  final TextEditingController confirmController;
  const ConfirmPasswordField({
    Key? key,
    required this.passwordController,
    required this.confirmController,
  }) : super(key: key);
  @override
  State<ConfirmPasswordField> createState() => _ConfirmPasswordFieldState();
}
class _ConfirmPasswordFieldState extends State<ConfirmPasswordField> {
  bool isPassword = true;
  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      controller: widget.confirmController,
        hintText:"Confirm Password",
      isPassword: isPassword,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please confirm your password';
        }
        if (value != widget.passwordController.text) {
          return 'Passwords do not match';
        }
        return null;
      },
    );
  }
}
