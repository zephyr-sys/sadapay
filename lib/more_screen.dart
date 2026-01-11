import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'splash_screen.dart'; // To handle logout navigation
import 'ai_chat_screen.dart'; // Import the new AI Chat screen

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get current user email/name if available, else default
    final user = FirebaseAuth.instance.currentUser;
    final String displayName = "Muhammad Mati Ur Rehman"; // Hardcoded from screenshot
    final String email = user?.email ?? "user@sadapay.pk";

    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7), // Light grey background
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- 1. PROFILE HEADER ---
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: const Color(0xFFE0F2F1), // Teal light
                      child: const Icon(Icons.person, color: Color(0xFF00D09C)),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Color(0xFF091F33),
                            ),
                          ),
                          Text(
                            email,
                            style: const TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // --- 2. LIMITS SECTION ---
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Limit", style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Incoming", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text("Rs. 395,500 left", style: TextStyle(color: Color(0xFFFF7043), fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Progress Bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: 0.1, // Approx 10% used
                        backgroundColor: Colors.grey.shade200,
                        color: const Color(0xFFFF7043),
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Your Rs. 400k monthly limit resets on the 1st of next month",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // --- 3. NEW: AI & CHAT WIDGET (The requested addition) ---
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AiChatMenuScreen()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF29B6F6), Color(0xFF0288D1)], // Blue Gradient
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                        child: const Icon(Icons.auto_awesome, color: Colors.white),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text("SadaPay AI & Chat", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                            SizedBox(height: 4),
                            Text("Ask Gemini or chat with friends", style: TextStyle(color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // --- 4. DOCUMENTS ---
              const Text("Documents", style: TextStyle(color: Colors.grey, fontSize: 14)),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: ListTile(
                  leading: CircleAvatar(backgroundColor: Colors.red.shade50, child: const Icon(Icons.description, color: Color(0xFFFF7043))),
                  title: const Text("Account statement", style: TextStyle(fontWeight: FontWeight.bold)),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                  onTap: () {},
                ),
              ),
              const SizedBox(height: 20),

              // --- 5. INFO SECTION ---
              Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: Column(
                  children: [
                    _buildInfoTile(Icons.help_outline, "Help center"),
                    const Divider(height: 1, indent: 20, endIndent: 20),
                    _buildInfoTile(Icons.privacy_tip_outlined, "Privacy policy"),
                    const Divider(height: 1, indent: 20, endIndent: 20),
                    _buildInfoTile(Icons.description_outlined, "Terms & conditions"),
                    const Divider(height: 1, indent: 20, endIndent: 20),
                    _buildInfoTile(Icons.calendar_today, "Schedule of charges"),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // --- 6. SETTINGS SECTION ---
              Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: Column(
                  children: [
                    _buildInfoTile(Icons.phone_iphone, "Manage devices"),
                    const Divider(height: 1, indent: 20, endIndent: 20),
                    _buildInfoTile(Icons.account_balance, "Raast ID management"),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // --- 7. LOG OUT ---
              InkWell(
                onTap: () {
                  FirebaseAuth.instance.signOut();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (c) => const SplashScreen()),
                        (route) => false,
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: const Color(0xFFFFEBEE), borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.logout, color: Colors.red),
                      ),
                      const SizedBox(width: 16),
                      const Text("Log out", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF091F33))),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // --- 8. FOOTER ---
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text("Developed for ", style: TextStyle(color: Colors.grey)),
                      Icon(Icons.flag, size: 16, color: Colors.green), // Mock flag
                      Text(" with ", style: TextStyle(color: Colors.grey)),
                      Icon(Icons.favorite, size: 16, color: Colors.red),
                      Text(" by ", style: TextStyle(color: Colors.grey)),
                      Icon(Icons.public, size: 16, color: Colors.blue),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text("App version: 0.1.11149", style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String title) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFFFF3E0), // Very light orange
        child: Icon(icon, color: const Color(0xFFFF7043), size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF091F33))),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {},
    );
  }
}