import 'package:flutter/material.dart';

import '../auth/forget_password.dart';
import '../auth/login_screen.dart';
import '../auth/signup_screen.dart';
import '../events/add_event_screen.dart';
import '../events/home_page.dart';
import '../favorite/favorite_screen.dart';
import '../onboarding/onboarding_screen.dart';
import '../profile/profile_screen.dart';
import '../splash/splash_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgetPassword = '/forgetPassword';
  static const String home = '/home';
  static const String favorite = '/favorite';
  static const String profile = '/profile';
  static const String addEvent = '/addEvent';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        onboarding: (context) => const OnBoardingScreen(),
        login: (context) => const LoginScreen(),
        signup: (context) => const SignUpScreen(),
        forgetPassword: (context) => const ForgetPassword(),
        home: (context) => const HomePage(),
        favorite: (context) => const FavoriteScreen(),
        profile: (context) => const ProfileScreen(),
        addEvent: (context) =>  AddEventScreen(),
      };
}
