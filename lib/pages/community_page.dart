import 'package:flutter/material.dart';

import '../widgets/footer.dart';
import '../widgets/navbar.dart';
import '../widgets/social_buttons.dart';

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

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
              "MARSHALL COMMUNITY",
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
              "Connect • Play • Compete • Grow",
              style: TextStyle(
                color: Colors.amber,
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 30),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                "Join the Marshall Community to get exclusive updates, participate in tournaments, watch gameplay videos, and connect with gamers from around the world.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                  height: 1.7,
                ),
              ),
            ),

            const SizedBox(height: 60),

            const SocialButtons(),

            const SizedBox(height: 60),

            Wrap(
              alignment: WrapAlignment.center,
              spacing: 25,
              runSpacing: 25,
              children: const [
                _InfoCard(
                  icon: Icons.campaign,
                  title: "Latest News",
                ),
                _InfoCard(
                  icon: Icons.emoji_events,
                  title: "Tournaments",
                ),
                _InfoCard(
                  icon: Icons.video_library,
                  title: "Gameplay Videos",
                ),
                _InfoCard(
                  icon: Icons.groups,
                  title: "Global Players",
                ),
              ],
            ),

            const SizedBox(height: 70),

            const Footer(),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const _InfoCard({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      height: 180,
      decoration: BoxDecoration(
        color: const Color(0xFF181818),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.amber),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: Colors.amber,
            size: 55,
          ),
          const SizedBox(height: 18),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}