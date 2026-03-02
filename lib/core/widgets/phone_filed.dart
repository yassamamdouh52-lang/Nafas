import 'package:flutter/material.dart';
import 'custom_form_field.dart';

class PhoneFiled extends StatelessWidget {
  const  PhoneFiled({super.key,});


  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      hintText: 'Phone',
      prefixIcon: Icons.person,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Phone is required';
        }
        return null;
      },
    );
  }
}
