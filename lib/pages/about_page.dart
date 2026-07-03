import 'package:flutter/material.dart';

import '../widgets/footer.dart';
import '../widgets/navbar.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Navbar(),

            const SizedBox(height: 80),

            const Text(
              "ABOUT MARSHALL",
              style: TextStyle(
                color: Colors.white,
                fontSize: 42,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "Marshall is a gaming platform focused on realistic open-world games, racing games and multiplayer experiences.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                  height: 1.7,
                ),
              ),
            ),

            const SizedBox(height: 80),

            const Footer(),
          ],
        ),
      ),
    );
  }
}