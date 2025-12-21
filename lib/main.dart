import 'package:flutter/material.dart';
import 'package:x_o_game/homescreen.dart';
import 'package:x_o_game/welcome_screen.dart';

void main() {
  runApp(XOGame());
}

class XOGame extends StatelessWidget {
  const XOGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        Homescreen.routeName: (_) => Homescreen(),
        WelcomeScreen.routeName: (_) => WelcomeScreen(),
      },
      initialRoute: WelcomeScreen.routeName,
    );
  }
}
