import 'package:flutter/material.dart';
import 'package:x_o_game/bord_item.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});
  static const String routeName = '/home screen';

  @override
  State<Homescreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<Homescreen> {
  List<String> boards = List.filled(9, '');
  late String player1Symbol;
  late String player2Symbol = player1Symbol == 'x' ? 'o' : 'x';
  int player1Score = 0;
  int player2Score = 0;
  int round = 1;
  bool isPlayer1Turn = true;

  @override
  Widget build(BuildContext context) {
    player1Symbol = ModalRoute.of(context)!.settings.arguments as String;

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff00D2FF), Color(0xff3A7BD5)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(44),
                ),
                clipBehavior: Clip.antiAlias,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      '${player1Symbol.toUpperCase()} : $player1Score',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${player2Symbol.toUpperCase()} : $player2Score',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "${isPlayer1Turn ? player1Symbol.toUpperCase() : player2Symbol.toUpperCase()} 's Turn",
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              Container(
                height: MediaQuery.sizeOf(context).height * .75,
                decoration: BoxDecoration(
                  color: Color(0xff000000),
                  borderRadius: BorderRadius.circular(36),
                ),
                clipBehavior: Clip.antiAlias,
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisExtent: MediaQuery.sizeOf(context).height * .25,
                    mainAxisSpacing: 1,
                    crossAxisSpacing: 1,
                  ),
                  itemBuilder: (_, index) => BordItem(
                    symbol: boards[index],
                    onPressed: onItemClicked,
                    index: index,
                  ),
                  itemCount: 9,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onItemClicked(int index) {
    if (boards[index].isNotEmpty) return;
    if (isPlayer1Turn) {
      boards[index] = player1Symbol;
    } else {
      boards[index] = player2Symbol;
    }

    if (checkWinner(player1Symbol)) {
      isPlayer1Turn = true;
      player1Score++;
      clearBord();
      return;
    }
    if (checkWinner(player2Symbol)) {
      isPlayer1Turn = false;
      player2Score++;
      clearBord();
      return;
    }

    isPlayer1Turn = !isPlayer1Turn;
    round++;
    if (round == 10) {
      clearBord();
      return;
    }

    setState(() {});
  }

  bool checkWinner(String symbol) {
    if (round < 5) return false;
    if (boards[0] == symbol && boards[4] == symbol && boards[8] == symbol) {
      return true;
    }
    if (boards[2] == symbol && boards[4] == symbol && boards[6] == symbol) {
      return true;
    }
    for (int i = 0; i <= 6; i += 3) {
      if (boards[i] == symbol &&
          boards[i + 1] == symbol &&
          boards[i + 2] == symbol) {
        return true;
      }
    }
    for (int i = 0; i <= 2; i++) {
      if (boards[i] == symbol &&
          boards[i + 3] == symbol &&
          boards[i + 6] == symbol) {
        return true;
      }
    }
    return false;
  }

  void clearBord() {
    boards = List.filled(9, '');
    round = 1;
    setState(() {});
  }
}
