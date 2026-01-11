import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Required for Firebase
import 'splash_screen.dart'; // Import the new entry point
import 'firebase_options.dart';

void main() async {
  // 1. Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialize Firebase (Make sure you have your google-services.json / GoogleService-Info.plist setup)
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const SadaPayCloneApp());
}

class SadaPayCloneApp extends StatelessWidget {
  const SadaPayCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SadaPay Clone',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF2F4F7),
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      // 3. CHANGE HOME TO SPLASH SCREEN
      // The Splash Screen will decide whether to go to Onboarding or PIN Screen
      home: const SplashScreen(),
    );
  }
}
