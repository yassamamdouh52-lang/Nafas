import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nafa/core/constants/app_colors.dart';
import 'package:nafa/core/constants/app_images.dart';
import 'package:nafa/core/constants/app_strings.dart';
import 'package:nafa/core/widgets/custom_scaffold.dart';
import 'package:nafa/core/widgets/custom_text.dart';
import '../../../core/widgets/custom_elevated_button.dart';

class onboardingscreen extends StatelessWidget {
  const onboardingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Column(
        children: [
          Image.asset(
            AppImages.nafas,
            width: MediaQuery.sizeOf(context).width * 0.4,
          ),
          SizedBox(height: 20),
          Image.asset(AppImages.start),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: CustomText(text: AppStrings.future, color: AppColors.white),
          ),
          const Spacer(flex: 1),
          CustomElevatedButton(text: AppStrings.next, onPressed: () {}),
        ],
      ),
    );
  }
}
