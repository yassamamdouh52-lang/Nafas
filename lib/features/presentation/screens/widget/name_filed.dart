import 'package:flutter/material.dart';
import '../../../../core/widgets/custom_form_field.dart';

class NameFiled extends StatelessWidget {
  const NameFiled({super.key,});


  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      hintText: 'Name',
      prefixIcon: Icons.person,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Name is required';
        }
        return null;
      },
    );
  }
}
