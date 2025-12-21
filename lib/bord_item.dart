import 'package:flutter/material.dart';

class BordItem extends StatelessWidget {
  
  String symbol;
  void Function(int) onPressed;
  int index;

  BordItem({
    required this.symbol,
    required this.onPressed,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onPressed(index);
      },
      child: Container(
        padding: EdgeInsets.all(8),
        color: Colors.white,
        child: symbol.isEmpty ? null : Image.asset('assets/images/$symbol.png'),
      ),
    );
  }
}
