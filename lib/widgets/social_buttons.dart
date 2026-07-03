import 'package:flutter/material.dart';

class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Join the Marshall Community",
          style: TextStyle(
            color: Colors.amber,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        const Text(
          "Follow us for the latest updates and future games.",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 16,
          ),
        ),

        const SizedBox(height: 35),

        Wrap(
          alignment: WrapAlignment.center,
          spacing: 20,
          runSpacing: 20,
          children: [
            _socialButton(
              icon: Icons.play_circle_fill,
              title: "YouTube",
              color: Colors.red,
            ),

            _socialButton(
              icon: Icons.camera_alt,
              title: "Instagram",
              color: Colors.pink,
            ),

            _socialButton(
              icon: Icons.public,
              title: "Community",
              color: Colors.indigo,
            ),

            _socialButton(
              icon: Icons.send,
              title: "Telegram",
              color: Colors.lightBlue,
            ),
          ],
        ),
      ],
    );
  }

  static Widget _socialButton({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return SizedBox(
      width: 190,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: Icon(
          icon,
          color: Colors.white,
        ),
        label: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}