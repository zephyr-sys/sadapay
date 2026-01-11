import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'onboarding_flow.dart';
import 'login_pin_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkUser();
  }

  void _checkUser() async {
    await Future.delayed(const Duration(seconds: 2)); // Branding Delay
    User? user = FirebaseAuth.instance.currentUser;

    if (mounted) {
      if (user != null) {
        // Logged in -> Verify PIN
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (c) => const LoginPinScreen()),
        );
      } else {
        // Not Logged in -> Onboarding
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (c) => const OnboardingPhoneScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFFF7043),
      body: Center(child: Icon(Icons.savings, size: 80, color: Colors.white)),
    );
  }
}
