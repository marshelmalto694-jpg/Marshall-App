import 'package:flutter/material.dart';

import '../widgets/footer.dart';
import '../widgets/navbar.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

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
              "CONTACT MARSHALL",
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
              "Let's Build the Future of Gaming Together",
              style: TextStyle(
                color: Colors.amber,
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 50),

            Container(
              width: 850,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: const Color(0xFF181818),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.amber),
              ),
              child: const Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.email,
                      color: Colors.amber,
                    ),
                    title: Text(
                      "support@marshallgaming.com",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  Divider(color: Colors.white24),

                  ListTile(
                    leading: Icon(
                      Icons.language,
                      color: Colors.amber,
                    ),
                    title: Text(
                      "www.marshallgaming.com",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  Divider(color: Colors.white24),

                  ListTile(
                    leading: Icon(
                      Icons.location_on,
                      color: Colors.amber,
                    ),
                    title: Text(
                      "India",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  Divider(color: Colors.white24),

                  ListTile(
                    leading: Icon(
                      Icons.access_time,
                      color: Colors.amber,
                    ),
                    title: Text(
                      "Support: Monday - Sunday (24x7)",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 70),

            const Footer(),
          ],
        ),
      ),
    );
  }
}