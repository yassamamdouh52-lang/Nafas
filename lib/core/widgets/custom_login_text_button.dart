import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nafa/core/constants/app_colors.dart';
import 'package:nafa/core/constants/app_strings.dart';
import 'package:nafa/core/routing/routes.dart';


class LoginTextRow extends StatelessWidget {
  const LoginTextRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Already a member? '),
        GestureDetector(
          onTap: () => ( Navigator.pushNamed(context,AppRoutes.loginScreen ) ),
          child: Text(AppStrings.login,style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: AppColors.green),),
        ),
      ],
    );
  }
}
