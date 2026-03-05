import 'package:flutter/material.dart';
import '../../../../core/widgets/custom_form_field.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({super.key, this.controller});

  final TextEditingController? controller;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool isPassword = true;

  String? validator(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      controller: widget.controller,
      hintText: "Password",
      prefixIcon: Icons.lock,
      isPassword: isPassword,
      validator: validator,
      suffixIcon: IconButton(
        icon: Icon(isPassword ? Icons.visibility_off : Icons.visibility),
        onPressed: () {
          setState(() {
            isPassword = !isPassword;
          });
        },
      ),
    );
  }
}
