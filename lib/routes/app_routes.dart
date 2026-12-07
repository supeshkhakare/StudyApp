import 'package:flutter/material.dart';
import '../view/screens/auth/login_screen.dart';
import '../view/screens/auth/sign_up_screen.dart';
import '../view/screens/main_screen.dart';
import '../view/screens/potd/potd_screen.dart';

import '../view/screens/chatbot/chatbot_screen.dart';
import '../view/screens/focus/focus_study_screen.dart';
import '../view/screens/project_info/project_info_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String signUp = '/signup';
  static const String home = '/home';
  static const String potd = '/potd';
  static const String chatbot = '/chatbot';
  static const String focusStudy = '/focus-study';
  static const String projectInfo = '/project-info';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signUp:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const MainScreen());
      case potd:
        return MaterialPageRoute(builder: (_) => const POTDScreen());
      case chatbot:
        return MaterialPageRoute(builder: (_) => const ChatbotScreen());
      case focusStudy:
        return MaterialPageRoute(builder: (_) => const FocusStudyScreen());
      case projectInfo:
        return MaterialPageRoute(builder: (_) => const ProjectInfoScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
