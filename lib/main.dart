import 'package:flutter/material.dart';
import 'package:random_game/core/routing/app_route.dart';
import 'package:random_game/core/theaming/app_theming.dart';
import 'package:random_game/screens/players_number_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.darkTheme,
      onGenerateRoute: AppRoute.generateRoute,
      initialRoute: PlayersNumberScreen.name,
    );
  }
}
