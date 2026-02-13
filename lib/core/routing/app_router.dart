import 'package:flutter/material.dart';
import 'package:interntasks/features/gold/presentation/screens/gold_screen.dart';
import '../../features/silver/presentation/screens/Silver_Screen.dart';
import '../persentation/home_screen.dart';
import 'routes.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.homeScreen:
        return MaterialPageRoute(builder: (context){
          return HomeScreen();
        });
      case AppRoutes.goldScreen:
        return MaterialPageRoute(builder: (context){
          return GoldScreen();
        });

      case AppRoutes.SilverScreen:
        return MaterialPageRoute(builder: (context){
          return SilverScreen();
        });

      default:
        return MaterialPageRoute(
          builder: (context) {
            return Scaffold(
              body: Center(
                child: Text('No route defined for ${settings.name}'),
              ),
            );
          },
        );

    }
  }
}