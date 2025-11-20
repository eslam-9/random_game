import 'package:flutter/material.dart';
import 'package:random_game/screens/players_number_screen.dart';

class AppRoute {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case PlayersNumberScreen.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const PlayersNumberScreen(),
        );

      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Page not found', style: TextStyle(fontSize: 20)),
            ),
          ),
        );
    }
  }
}
