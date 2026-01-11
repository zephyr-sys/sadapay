import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Required for Clipboard

class LoadMoneyScreen extends StatelessWidget {
  const LoadMoneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Load money",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF091F33),
              ),
            ),
            const SizedBox(height: 8),
            // RichText for the colored limit display
            RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 14, color: Colors.grey),
                children: [
                  TextSpan(
                    text: "Rs. 395,500 ",
                    style: TextStyle(color: Color(0xFFFF7043), fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: "incoming limit left this month"),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Section 1: Local Transfers
            const Text(
              "Receive local transfers",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF091F33)),
            ),
            const SizedBox(height: 12),
            _buildCopyCard(
              context,
              label: "My SadaPay account number",
              value: "03274620717",
            ),

            const SizedBox(height: 24),

            // Section 2: International Transfers
            const Text(
              "Receive international transfers",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF091F33)),
            ),
            const SizedBox(height: 12),
            _buildCopyCard(
              context,
              label: "My SadaPay IBAN number",
              value: "PK85 SADA 0000 0032 7462 0717",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCopyCard(BuildContext context, {required String label, required String value}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 8),
          SelectableText( // Allows user to select text manually if needed
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xFF091F33),
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: () {
              Clipboard.setData(ClipboardData(text: value));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Copied to clipboard"),
                  duration: Duration(seconds: 1),
                ),
              );
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.copy, color: Color(0xFFFF7043), size: 20),
                SizedBox(width: 8),
                Text(
                  "Copy",
                  style: TextStyle(
                    color: Color(0xFFFF7043),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}