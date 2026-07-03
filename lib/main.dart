import 'package:flutter/material.dart';

import 'pages/home_page.dart';
import 'pages/games_page.dart';
import 'pages/about_page.dart';
import 'pages/community_page.dart';
import 'pages/contact_page.dart';

void main() {
  runApp(const MarshallApp());
}

class MarshallApp extends StatelessWidget {
  const MarshallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Marshall",

      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.amber,
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),

      initialRoute: "/",

      routes: {
        "/": (context) => const HomePage(),
        "/games": (context) => const GamesPage(),
        "/about": (context) => const AboutPage(),
        "/community": (context) => const CommunityPage(),
        "/contact": (context) => const ContactPage(),
      },
    );
  }
}