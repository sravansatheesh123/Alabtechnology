import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  String animatedText = "";
  String fullText = "WELCOME";
  int index = 0;

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }
  void _startAnimation() {
    Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (index < fullText.length) {
        setState(() {
          animatedText += fullText[index];
          index++;
        });
      } else {
        timer.cancel();
        Future.delayed(const Duration(milliseconds: 800), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF05A090),
      body: Center(
        child: Text(
          animatedText,
          style: const TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}
