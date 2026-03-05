import 'package:flutter/cupertino.dart';
import 'package:nafa/core/widgets/social_login_button.dart';

class SocialButtonsRow extends StatelessWidget {
  const SocialButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
    mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SocialLoginButton(
          assetPath: 'assets/icons/google1.png',
          onPressed: () => print(""),
        ),
        SocialLoginButton(
          assetPath: 'assets/icons/apple.png',
          onPressed: () => print(""),
        ),
        SocialLoginButton(
          assetPath: 'assets/icons/facebook1.png',
          onPressed: () => print(""),
        ),
      ],
    );
  }
}