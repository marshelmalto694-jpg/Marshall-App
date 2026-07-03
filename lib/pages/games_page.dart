import 'package:flutter/material.dart';

import '../widgets/footer.dart';
import '../widgets/game_card.dart';
import '../widgets/navbar.dart';

class GamesPage extends StatelessWidget {
  const GamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Navbar(),

            const SizedBox(height: 60),

            const Text(
              "MARSHALL FREE GAMES",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 46,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Play Free Browser Games",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.amber,
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 60),

            const Wrap(
              alignment: WrapAlignment.center,
              spacing: 30,
              runSpacing: 30,
              children: [
                GameCard(
                  gameName: "2048",
                  gameUrl: "https://play2048.co/",
                ),

                GameCard(
                  gameName: "Snake",
                  gameUrl: "https://playsnake.org/",
                ),

                GameCard(
                  gameName: "Hextris",
                  gameUrl: "https://hextris.io/",
                ),

                GameCard(
                  gameName: "Pac-Man",
                  gameUrl: "https://freepacman.org/",
                ),

                GameCard(
                  gameName: "Tetris",
                  gameUrl: "https://tetris.com/play-tetris",
                ),

                GameCard(
                  gameName: "Chess",
                  gameUrl: "https://www.chess.com/play/computer",
                ),
              ],
            ),

            const SizedBox(height: 70),

            Container(
              width: 950,
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Color(0xFF181818),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.amber),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.sports_esports,
                    color: Colors.amber,
                    size: 70,
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Enjoy free browser games directly from Marshall. More exciting games will be added soon.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 60),

            const Footer(),
          ],
        ),
      ),
    );
  }
}