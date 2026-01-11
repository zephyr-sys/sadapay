import 'package:flutter/material.dart';

// ============================================================================
// SCREEN 1: SELECT RECIPIENT (Main Entry)
// Matches
// ============================================================================
class SendMoneyRecipientScreen extends StatefulWidget {
  const SendMoneyRecipientScreen({super.key});

  @override
  State<SendMoneyRecipientScreen> createState() => _SendMoneyRecipientScreenState();
}

class _SendMoneyRecipientScreenState extends State<SendMoneyRecipientScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _showBankOption = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        // Show "Select Bank" option if user types numbers (account number logic)
        _showBankOption = _searchController.text.isNotEmpty &&
            RegExp(r'^[0-9]+$').hasMatch(_searchController.text);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Send money", style: TextStyle(color: Color(0xFF091F33), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        actions: [
          TextButton(onPressed: (){}, child: const Text("Get help", style: TextStyle(color: Color(0xFFFF7043), fontWeight: FontWeight.bold)))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Enter IBAN, Raast ID, account or name", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
            // Search Bar
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "PK19SADA...",
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: Colors.black)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: Color(0xFF00D09C), width: 2)),
              ),
            ),
            const SizedBox(height: 24),

            // Conditional: Show "Select Bank" if typing numbers
            if (_showBankOption)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(backgroundColor: const Color(0xFFFFEBE5), child: const Icon(Icons.account_balance, color: Color(0xFFFF7043))),
                title: const Text("Select the bank", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF091F33))),
                subtitle: const Text("Enter full account number & tap here"),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (c) => ChooseBankScreen(accountNumber: _searchController.text)));
                },
              )
            else ...[
              const Text("RECIPIENTS", style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              // Recent Recipients List
              Expanded(
                child: ListView(
                  children: [
                    _buildRecipientItem("MARIYEM SAJID", "JazzCash *6751", "JC"),
                    _buildRecipientItem("MUHAMMAD HAMZA", "Faysal Bank *0471", "FB"),
                    _buildRecipientItem("RIQZA MARYAM", "SadaPay *8419", "SP", isSadaPay: true),
                    _buildRecipientItem("SYED NABEEL", "NayaPay *1062", "NP"),
                  ],
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildRecipientItem(String name, String detail, String initials, {bool isSadaPay = false}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
      leading: CircleAvatar(
        radius: 24,
        backgroundColor: isSadaPay ? const Color(0xFF00D09C) : Colors.grey.shade100,
        child: isSadaPay
            ? const Icon(Icons.all_inclusive, color: Colors.white)
            : Text(initials, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF091F33))),
      subtitle: Text(detail, style: const TextStyle(color: Colors.grey)),
      onTap: () {
        // Go to Amount Screen
        Navigator.push(context, MaterialPageRoute(builder: (c) => EnterAmountScreen(recipientName: name)));
      },
    );
  }
}

// ============================================================================
// SCREEN 2: CHOOSE BANK
// Matches
// ============================================================================
class ChooseBankScreen extends StatelessWidget {
  final String accountNumber;
  const ChooseBankScreen({super.key, required this.accountNumber});

  @override
  Widget build(BuildContext context) {
    final banks = ["SadaPay", "JazzCash", "EasyPaisa", "HBL", "Meezan Bank", "UBL", "Allied Bank"];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Choose institution", style: TextStyle(color: Color(0xFF091F33), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: banks.length,
              separatorBuilder: (c, i) => const Divider(height: 1, indent: 70),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.white,
                    backgroundImage: const NetworkImage("https://via.placeholder.com/50"), // Placeholder logos
                    child: Text(banks[index][0], style: const TextStyle(color: Colors.black)),
                  ),
                  title: Text(banks[index]),
                  onTap: () {
                    // Go to Amount Screen
                    Navigator.push(context, MaterialPageRoute(builder: (c) => EnterAmountScreen(recipientName: banks[index])));
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// SCREEN 3: ENTER AMOUNT
// Matches - The Coral/Orange Screen
// ============================================================================
class EnterAmountScreen extends StatefulWidget {
  final String recipientName;
  const EnterAmountScreen({super.key, required this.recipientName});

  @override
  State<EnterAmountScreen> createState() => _EnterAmountScreenState();
}

class _EnterAmountScreenState extends State<EnterAmountScreen> {
  String _amount = "";

  void _onKeyPressed(String val) {
    setState(() {
      if (_amount.length < 7) _amount += val;
    });
  }

  void _onBackspace() {
    setState(() {
      if (_amount.isNotEmpty) _amount = _amount.substring(0, _amount.length - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF7043), // SadaPay Coral
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        centerTitle: true,
        title: Column(
          children: const [
            Text("Current balance", style: TextStyle(color: Colors.white70, fontSize: 12)),
            Text("Rs. 54,200", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
        actions: [
          TextButton(onPressed: (){}, child: const Text("Get help", style: TextStyle(color: Colors.white)))
        ],
      ),
      body: Column(
        children: [
          const Spacer(),
          // Amount Display
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              const Text("Rs. ", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
              Text(_amount.isEmpty ? "0" : _amount, style: const TextStyle(color: Colors.white, fontSize: 64, fontWeight: FontWeight.bold)),
            ],
          ),
          const Spacer(),
          // Keypad
          _buildKeypad(),
          // Bottom Buttons
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF212121),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
                      ),
                      child: const Text("Request", style: TextStyle(fontSize: 18, color: Colors.white))
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                      onPressed: _amount.isNotEmpty ? () {
                        Navigator.push(context, MaterialPageRoute(builder: (c) => ConfirmTransactionScreen(amount: _amount, recipient: widget.recipientName)));
                      } : null,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF212121),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
                      ),
                      child: const Text("Send", style: TextStyle(fontSize: 18, color: Colors.white))
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeypad() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 12,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 1.5),
        itemBuilder: (context, index) {
          if (index == 9) return const SizedBox();
          if (index == 11) return IconButton(onPressed: _onBackspace, icon: const Icon(Icons.backspace_outlined, color: Colors.white));
          int number = index == 10 ? 0 : index + 1;
          return InkWell(
            onTap: () => _onKeyPressed(number.toString()),
            child: Center(child: Text("$number", style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold))),
          );
        },
      ),
    );
  }
}

// ============================================================================
// SCREEN 4: CONFIRMATION
// Matches
// ============================================================================
class ConfirmTransactionScreen extends StatelessWidget {
  final String amount;
  final String recipient;
  const ConfirmTransactionScreen({super.key, required this.amount, required this.recipient});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      appBar: AppBar(
        title: const Text("Confirm", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        actions: [IconButton(onPressed: (){}, icon: const Icon(Icons.close, color: Colors.black))],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Recipient Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Row(
                children: [
                  CircleAvatar(backgroundColor: Colors.red.shade50, child: const Icon(Icons.person, color: Colors.red)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(recipient, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const Text("PK62JCMA01099...", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Icon(Icons.edit, size: 16, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Amount Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Recipient will get", style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Text("Rs. $amount", style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const Divider(height: 24),
                  Row(
                    children: const [
                      Text("Sender fee", style: TextStyle(color: Colors.grey)),
                      Spacer(),
                      Text("Rs. 0 🎉", style: TextStyle(color: Color(0xFF00D09C), fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Note Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  // Purpose Dropdown Mock
                  Row(
                    children: const [
                      Text("Purpose", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12)
                    ),
                    child: Row(
                      children: const [
                        Text("Others"),
                        Spacer(),
                        Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: InputDecoration(
                      hintText: "e.g. today's lunch 🍕",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
                      contentPadding: const EdgeInsets.all(12),
                    ),
                  )
                ],
              ),
            ),
            const Spacer(),
            // Send Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (c) => TransactionSuccessScreen(amount: amount, recipient: recipient)));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7043),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text("Send Rs. $amount", style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 5: SUCCESS
// Matches
// ============================================================================
class TransactionSuccessScreen extends StatelessWidget {
  final String amount;
  final String recipient;
  const TransactionSuccessScreen({super.key, required this.amount, required this.recipient});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.all_inclusive, color: Color(0xFF00D09C)), // Logo Placeholder
            SizedBox(width: 8),
            Text("SADAPAY", style: TextStyle(color: Color(0xFF091F33), fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          ],
        ),
        actions: [
          TextButton(onPressed: (){}, child: const Text("Share", style: TextStyle(color: Color(0xFFFF7043), fontWeight: FontWeight.bold)))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Receipt Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))],
              ),
              child: Column(
                children: [
                  // Success Icon Circle
                  Container(
                    width: 80,
                    height: 80,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF7043),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.check, color: Colors.white, size: 40),
                  ),
                  const SizedBox(height: 24),
                  Text("Rs. $amount", style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Text("You sent to\n$recipient", textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Color(0xFF091F33), fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  const Text("Powered by Raast", style: TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 30),
                  const Divider(),
                  const SizedBox(height: 16),
                  _buildDetailRow("Date & Time (PKT)", "09 January 2026, 02:34 PM"),
                  const SizedBox(height: 16),
                  _buildDetailRow("Receiver's Account", "JazzCash *6751"),
                  const SizedBox(height: 16),
                  _buildDetailRow("Reference Number", "Raast-556177"),
                ],
              ),
            ),
            const Spacer(),
            // Bottom Promo Banner (Netflix)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Stream Netflix\nfor less 🍿🎬", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text("Get lower fees with SadaPay", style: TextStyle(color: Colors.grey, fontSize: 10)),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.movie, color: Colors.red),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF091F33),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Done", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Color(0xFF091F33), fontSize: 14, fontWeight: FontWeight.w500)),
      ],
    );
  }
}