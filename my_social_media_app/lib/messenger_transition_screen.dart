import 'package:flutter/material.dart';
import 'dart:async';
import 'messenger_screen.dart';

class MessengerTransitionScreen extends StatefulWidget {
  const MessengerTransitionScreen({super.key});

  @override
  State<MessengerTransitionScreen> createState() => _MessengerTransitionScreenState();
}

class _MessengerTransitionScreenState extends State<MessengerTransitionScreen> {
  @override
  void initState() {
    super.initState();
    // Delay for 1.2 seconds, then transition to the actual Messenger screen
    Timer(const Duration(milliseconds: 1200), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => const MessengerScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
      body: Center(
        child: TweenAnimationBuilder(
          duration: const Duration(milliseconds: 800),
          tween: Tween<double>(begin: 0.0, end: 1.0),
          curve: Curves.elasticOut,
          builder: (context, double value, child) {
            return Transform.scale(
              scale: value,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1877F2).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.bolt_rounded,
                      size: 100,
                      color: Color(0xFF1877F2),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "peace-ssenger",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1877F2),
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}