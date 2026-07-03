import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class GameCard extends StatelessWidget {
  final String gameName;
  final String gameUrl;

  const GameCard({
    super.key,
    required this.gameName,
    required this.gameUrl,
  });

  Future<void> _launchGame() async {
    final Uri url = Uri.parse(gameUrl);

    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception("Could not launch $gameUrl");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: const Color(0xFF181818),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.amber,
          width: 1.2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 170,
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Center(
                child: Icon(
                  Icons.sports_esports,
                  size: 70,
                  color: Colors.amber,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              gameName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              "Free Browser Game",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 18),

            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.amber, size: 18),
                SizedBox(width: 5),
                Text(
                  "Free",
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(width: 20),
                Icon(Icons.circle, color: Colors.green, size: 12),
                SizedBox(width: 5),
                Text(
                  "Online",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),

            const SizedBox(height: 22),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _launchGame,
                icon: const Icon(Icons.play_arrow),
                label: const Text("Play Now"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}