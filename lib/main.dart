import 'package:flutter/material.dart' show Align, Alignment, AnimatedOpacity, BoxDecoration, BoxFit, BuildContext, Color, ColorScheme, Container, Curves, Image, LinearGradient, MaterialApp, MaterialPageRoute, Navigator, Scaffold, State, StatefulWidget, StatelessWidget, ThemeData, Widget, WidgetsBinding, runApp;
import 'onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'S@LY Software & Hardware',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2A63B8)),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _logoVisible = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (!mounted) return;
      setState(() {
        _logoVisible = true;
      });
    });

    Future.delayed(const Duration(milliseconds: 4200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE9EDF3),
              Color(0xFFAEC3E6),
              Color(0xFF0D4AA5),
            ],
            stops: [0.0, 0.56, 1.0],
          ),
        ),
        child: Align(
          alignment: const Alignment(0, 0.02),
          child: AnimatedOpacity(
            opacity: _logoVisible ? 1 : 0,
            duration: const Duration(seconds: 1),
            curve: Curves.easeOut,
            child: Image.asset(
              'assets/images/logo.png',
              width: 245,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
