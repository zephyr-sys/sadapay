import 'package:flutter/material.dart';
import 'transaction_history.dart';
import 'mobile_topup_flow.dart';
import 'qr_scanner_screen.dart';
import 'my_cards_screen.dart';
import 'load_money_screen.dart'; // Import Load Money
import 'send_money_flow.dart';   // Import Send Money
import 'more_screen.dart';       // Import the new More Screen

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  void _onBottomNavTapped(int index) {
    if (index == 1) {
      // Index 1: Payments (Modal) - Does not switch tabs
      showPaymentsModal(context);
    } else if (index == 2) {
      // Index 2: Scan QR (Push Screen) - Does not switch tabs
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const QrScannerScreen()),
      );
    } else {
      // Index 0 (Personal) or 3 (More): Switch the screen
      setState(() => _selectedIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // SWITCH LOGIC: If index is 3, show MoreScreen, else show Home
      body: _selectedIndex == 3
          ? const MoreScreen()
          : const HomeScreenContent(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFFF7043), // SadaPay Orange
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Personal"),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: "Payments",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner),
            label: "Scan QR",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: "More"),
        ],
      ),
    );
  }
}

// ============================================================================
// HOME SCREEN CONTENT
// (This contains all the widgets that were previously directly in the Dashboard)
// ============================================================================
class HomeScreenContent extends StatelessWidget {
  const HomeScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- TOP HEADER (Balance & Actions) ---
            IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MyCardsScreen(),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00D09C), // SadaPay Teal
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  "Current Balance",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Rs. 54,200", // Updated dummy balance
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 40),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.circle,
                                      color: Colors.red.withOpacity(0.8),
                                      size: 24,
                                    ),
                                    Transform.translate(
                                      offset: const Offset(-10, 0),
                                      child: Icon(
                                        Icons.circle,
                                        color: Colors.amber.withOpacity(0.8),
                                        size: 24,
                                      ),
                                    ),
                                  ],
                                ),
                                const Icon(
                                  Icons.arrow_forward,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 4,
                    child: Column(
                      children: [
                        // Load Money Button
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (c) => const LoadMoneyScreen())
                              );
                            },
                            child: _buildActionCard(
                              color: const Color(0xFF29B6F6),
                              icon: Icons.arrow_downward,
                              label: "Load\nMoney",
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Send & Request Button
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (c) => const SendMoneyRecipientScreen())
                              );
                            },
                            child: _buildActionCard(
                              color: const Color(0xFFFF7043),
                              icon: Icons.arrow_outward,
                              label: "Send &\nRequest",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // --- TRANSACTIONS HEADER ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Transactions",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TransactionHistoryScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "See all",
                    style: TextStyle(color: Color(0xFFFF7043)),
                  ),
                ),
              ],
            ),

            // Recent Transaction Item
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.movie_creation_outlined,
                    color: Colors.blue,
                  ),
                ),
                title: const Text(
                  "Netflix.com\nSingapore Sgp",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                subtitle: const Padding(
                  padding: EdgeInsets.only(top: 4.0),
                  child: Text("11:58 PM", style: TextStyle(fontSize: 12)),
                ),
                trailing: const Text(
                  "- Rs. 524.74",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // --- DISCOVER SECTION ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: const [
                    Text(
                      "Discover",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(width: 6),
                    Icon(
                      Icons.play_circle_fill,
                      color: Color(0xFFFF7043),
                      size: 16,
                    ),
                  ],
                ),
                const Icon(Icons.close, color: Colors.grey, size: 20),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                children: [
                  _buildDiscoverCard(
                    title: "Load money to\nyour account",
                    imageIcon: Icons.monetization_on,
                    iconColor: Colors.amber,
                  ),
                  _buildDiscoverCard(
                    title: "Order your\nphysical card",
                    imageIcon: Icons.credit_card,
                    iconColor: const Color(0xFF00D09C),
                  ),
                  _buildDiscoverCard(
                    title: "Welcome to\nSadaPay!",
                    imageIcon: Icons.celebration,
                    iconColor: Colors.purple,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required Color color,
    required IconData icon,
    required String label,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscoverCard({
    required String title,
    required IconData imageIcon,
    required Color iconColor,
  }) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
          Expanded(
            child: Center(child: Icon(imageIcon, size: 60, color: iconColor)),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ],
      ),
    );
  }
}