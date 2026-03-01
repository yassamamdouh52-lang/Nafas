import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nafa/core/widgets/custom_scaffold.dart';
import '../core/widgets/custom_ElevatedButton.dart';
import '../core/widgets/nafas_image.dart';
class onboardingscreen extends StatelessWidget {
  const onboardingscreen({super.key});
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Column(
        children: [
          NafasImage(width: MediaQuery.sizeOf(context).width * 0.4),
          SizedBox(height: 20),
          Image.asset("assets/images/start.png"),
          SizedBox(height: 20,),
         Padding(
           padding: const EdgeInsets.all(20.0),
           child: Text ("Your future is determined by you; the important thing is to know how to choose wisely.",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
         ),
          const Spacer(flex: 1,),
          CustomElevatedButton(text: 'Next',  onPressed: () {}),
        ],
      ),
    );
  }
}
