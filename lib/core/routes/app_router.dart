import 'package:flutter/material.dart';
import 'paths.dart';
import 'package:flutter_chat_app/presentation/auth/login_page.dart';
import 'package:flutter_chat_app/presentation/auth/signup_page.dart';
import 'package:flutter_chat_app/presentation/home/home_page.dart';
import 'package:flutter_chat_app/presentation/chat/chat_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Paths.login:
        return MaterialPageRoute(builder: (_) => LoginPage());
      case Paths.signup:
        return MaterialPageRoute(builder: (_) => SignupPage());
      case Paths.home:
        return MaterialPageRoute(builder: (_) => HomePage());
      case Paths.chat:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
            builder: (_) => ChatPage(
                  receiverUser: args!['receiverUser'],
                ));
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
