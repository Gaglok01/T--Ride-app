import 'package:flutter/material.dart';
import 'package:t_ride/Screens/account_screen.dart';
import 'package:t_ride/Screens/activity_screen.dart';
import 'package:t_ride/Screens/home_screen.dart';
import 'package:t_ride/Screens/login_screen.dart';
import 'package:t_ride/Screens/map_screen.dart';
import 'package:t_ride/Screens/onboarding_screen.dart';
import 'package:t_ride/Screens/services_screen.dart';
import 'package:t_ride/Screens/splash_screen.dart';



class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const map = '/map';
  static const home = '/home';
  static const services = '/services';
  static const activity = '/activity';
  static const account = '/account';

  static Map<String, WidgetBuilder> routes = {
    splash: (_) => const SplashScreen(),
    onboarding: (_) => const OnboardingScreen(),
    login: (_) => const LoginScreen(),
    map: (_) => const MapScreen(),
    home: (_) => const HomeScreen(),
    services: (_) => const ServicesScreen(),
    activity: (_) => const ActivityScreen(),
    account: (_) => const AccountScreen(),
  };
}
