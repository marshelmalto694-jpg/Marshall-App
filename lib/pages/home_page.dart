import 'package:flutter/material.dart';

import '../widgets/navbar.dart';
import '../widgets/hero_section.dart';
import '../widgets/feature_card.dart';
import '../widgets/game_card.dart';
import '../widgets/social_buttons.dart';
import '../widgets/footer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Navbar(),

            const HeroSection(),

            const SizedBox(height: 60),

            const Text(
              "Why Choose Marshall?",
              style: TextStyle(
                color: Colors.amber,
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            const Wrap(
              alignment: WrapAlignment.center,
              spacing: 20,
              runSpacing: 20,
              children: [
                FeatureCard(
                  title: "Free Browser Games",
                  icon: Icons.sports_esports,
                ),
                FeatureCard(
                  title: "Fast Performance",
                  icon: Icons.flash_on,
                ),
                FeatureCard(
                  title: "Play Anywhere",
                  icon: Icons.public,
                ),
              ],
            ),

            const SizedBox(height: 70),

            const Text(
              "Featured Games",
              style: TextStyle(
                color: Colors.amber,
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            const Wrap(
              alignment: WrapAlignment.center,
              spacing: 25,
              runSpacing: 25,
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
              ],
            ),

            const SizedBox(height: 70),

            const SocialButtons(),

            const SizedBox(height: 60),

            const Footer(),
          ],
        ),
      ),
    );
  }
}