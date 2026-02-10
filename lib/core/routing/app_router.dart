import 'package:flutter/material.dart';
import 'package:goldey/core/persentation/home_screen.dart';
import 'package:goldey/core/routing/routes.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.homeScreen:
        return MaterialPageRoute(
          builder: (context) {
            return HomeScreen();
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
