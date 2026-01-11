import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'splash_screen.dart';
import 'dashboard_screen.dart'; // Ensure this matches your dashboard file name

class LoginPinScreen extends StatefulWidget {
  const LoginPinScreen({super.key});
  @override
  State<LoginPinScreen> createState() => _LoginPinScreenState();
}

class _LoginPinScreenState extends State<LoginPinScreen> {
  List<String> currentPin = [];

  void _onKeyPressed(String value) {
    setState(() {
      if (currentPin.length < 5) currentPin.add(value);
    });
    if (currentPin.length == 5) _verifyPin();
  }

  Future<void> _verifyPin() async {
    final prefs = await SharedPreferences.getInstance();
    String? storedPin = prefs.getString('user_pin');

    // If no PIN found (e.g. cleared data), default or force logout
    if (storedPin == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No PIN found. Please login again.")),
      );
      FirebaseAuth.instance.signOut();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (c) => const SplashScreen()),
      );
      return;
    }

    if (currentPin.join() == storedPin) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (c) => const DashboardScreen()),
      );
    } else {
      setState(() => currentPin.clear());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Incorrect PIN"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF7043),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            const Text(
              "Welcome Back!",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                5,
                    (index) => Container(
                  width: 16,
                  height: 16,
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: index < currentPin.length
                        ? Colors.white
                        : const Color(0xFFBF5F45),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            const Spacer(),
            _buildNumberPad(),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () {
                FirebaseAuth.instance.signOut();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (c) => const SplashScreen()),
                );
              },
              child: const Text(
                "Forgot PIN? (Logout)",
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberPad() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 12,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 1.6,
        ),
        itemBuilder: (context, index) {
          if (index == 9) return const SizedBox();
          if (index == 11) {
            return IconButton(
              onPressed: () => setState(() {
                if (currentPin.isNotEmpty) currentPin.removeLast();
              }),
              icon: const Icon(Icons.backspace_outlined, color: Colors.white),
            );
          }
          int number = index == 10 ? 0 : index + 1;
          return InkWell(
            onTap: () => _onKeyPressed(number.toString()),
            child: Center(
              child: Text(
                "$number",
                style: const TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          );
        },
      ),
    );
  }
}
