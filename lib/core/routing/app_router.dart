import 'package:flutter/material.dart';
import 'package:nafa/core/routing/routes.dart';
import '../../features/presentation/screens/login_screen.dart';
import '../../features/presentation/screens/register_user_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.loginScreen:
        return MaterialPageRoute(builder: (context) => LoginScreen());
      case AppRoutes.registerUserScreen:
      return MaterialPageRoute(builder: (context) => RegisterUserScreen());
      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(child: Text("No route defined for ${settings.name}")),
          ),
        );
    }
  }
}


// case AppRoutes.registerUserScreen:
//   return MaterialPageRoute(builder: (context) => RegisterUserScreen());
