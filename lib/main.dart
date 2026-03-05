import 'package:flutter/material.dart';
import 'package:nafa/core/routing/app_router.dart';
import 'package:nafa/core/routing/routes.dart';

void main() {
  runApp(const Nafas());
}

class Nafas extends StatelessWidget {
  const Nafas({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

debugShowCheckedModeBanner: false,
  initialRoute: AppRoutes.registerUserScreen,
   onGenerateRoute: AppRouter().generateRoute,
    );}}