import 'package:flutter/material.dart';
import 'package:x_o_game/homescreen.dart';

class WelcomeItem extends StatelessWidget {
  String symbol;

  WelcomeItem({required this.symbol});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () {
          Navigator.of(
            context,
          ).pushNamed(Homescreen.routeName, arguments: symbol);
        },
        child: Container(
          padding: EdgeInsets.all(38),
          height: 164,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
          ),
          child: Image.asset('assets/images/$symbol.png', fit: BoxFit.fill),
        ),
      ),
    );
  }
}
