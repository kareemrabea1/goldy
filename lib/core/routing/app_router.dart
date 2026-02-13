import 'package:flutter/material.dart';
import 'package:goldey/core/persentation/home_screen.dart';
import 'package:goldey/core/routing/routes.dart';
import 'package:goldey/features/gold/persention/view/gold_screen.dart';
import 'package:goldey/features/silver/persention/view/silver_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.homeScreen:
        return MaterialPageRoute(
          builder: (context) {
            return HomeScreen();
          },
        );
      case AppRoutes.goldScreen:
        return MaterialPageRoute(
          builder: (context) {
            return GoldScreen();
          },
        );
      case AppRoutes.silverScreen:
        return MaterialPageRoute(
          builder: (context) {
            return SilverScreen();
          },
        );
      default:
        return MaterialPageRoute(
          builder: (context) {
            return Scaffold(
              body: Center(child: Text('No route defiend for${settings.name}')),
            );
          },
        );
    }
  }
}
