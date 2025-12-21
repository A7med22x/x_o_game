import 'package:flutter/material.dart';
import 'package:x_o_game/homescreen.dart';
import 'package:x_o_game/welcome_item.dart';

class WelcomeScreen extends StatelessWidget {
  static const String routeName = '/welcome screen';
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff00D2FF), Color(0xff3A7BD5)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Image.asset('assets/images/tic_tac_toe.png', fit: BoxFit.cover),
              Spacer(),
              Text(
                'Pick who goes first?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    WelcomeItem(symbol: 'x'),
                    SizedBox(width: 16),
                    WelcomeItem(symbol: 'o'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
