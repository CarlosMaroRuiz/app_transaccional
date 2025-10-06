import 'package:flutter/material.dart';
import 'package:movil_trans/common/iu/navigation/main_navigation.dart';
import 'package:movil_trans/features/auth/presentation/pages/signIn_page.dart';
import 'package:movil_trans/features/auth/presentation/pages/signUp_page.dart';

class AppRoutes {

  static const String home = '/home';
  static const String login = '/login';
  static const String register = '/register';
  static const String main = '/main'; 
  static const String initialRoute = login;
  

  static Map<String, WidgetBuilder> get routes => {
    login: (context) => SignInPage(),
    register: (context) => SignupPage(),
    main: (context) => const MainNavigation(), 
    home: (context) => const MainNavigation(), 

  };
  

  
  static void navigateReplacementTo(BuildContext context, String routeName, {Object? arguments}) {
    Navigator.of(context).pushReplacementNamed(routeName, arguments: arguments);
  }


}