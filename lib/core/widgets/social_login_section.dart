import 'package:flutter/cupertino.dart';
import 'package:nafa/core/widgets/social_buttons_row.dart';

import 'custom_divider.dart';
import 'custom_login_text_button.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        CustomDivider(),
        SizedBox(height: 10),
        SocialButtonsRow(),
        SizedBox(height: 10),
        LoginTextRow(),
      ],
    );
  }
}