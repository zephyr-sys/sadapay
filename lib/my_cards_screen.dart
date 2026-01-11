import 'package:flutter/material.dart';

class MyCardsScreen extends StatefulWidget {
  const MyCardsScreen({super.key});

  @override
  State<MyCardsScreen> createState() => _MyCardsScreenState();
}

class _MyCardsScreenState extends State<MyCardsScreen> {
  // Toggle state: true = Virtual, false = Physical
  bool _isVirtual = true;
  bool _isFrozen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        centerTitle: true,
        title: const Text(
          "My cards",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // --- TOGGLE SWITCH (Virtual | Physical) ---
            Container(
              height: 45,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  _buildTabButton("Virtual", _isVirtual),
                  _buildTabButton("Physical", !_isVirtual),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // --- CARD DISPLAY ---
            _isVirtual ? _buildVirtualCard() : _buildPhysicalCard(),

            const SizedBox(height: 40),

            // --- OPTIONS LIST ---
            // 1. Freeze Card (Common to both)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              secondary: const Icon(Icons.ac_unit, color: Colors.redAccent),
              title: const Text(
                "Freeze card",
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: const Text(
                "Lock this card temporarily",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              value: _isFrozen,
              activeThumbColor: const Color(0xFF00D09C),
              onChanged: (val) => setState(() => _isFrozen = val),
            ),

            // 2. Physical Card Only Options
            if (!_isVirtual) ...[
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.cached, color: Colors.redAccent),
                title: const Text(
                  "Reissue card",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                subtitle: const Text(
                  "Block this card permanently and\nissue a new physical card",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                onTap: () {},
              ),
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.shield_outlined,
                  color: Colors.redAccent,
                ),
                title: const Text(
                  "Change debit card PIN",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                subtitle: const Text(
                  "Update debit card PIN",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                onTap: () {},
              ),
            ],
          ],
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildTabButton(String text, bool isSelected) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _isVirtual = text == "Virtual"),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
              ),
            ]
                : null,
          ),
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.black : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  // VIRTUAL CARD WIDGET
  Widget _buildVirtualCard() {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F4F7), // Light greyish background
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Icon(
              Icons.all_inclusive,
              size: 40,
              color: const Color(0xFFFF7043),
            ), // Using Infinity as placeholder logo
          ),
          const Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 4.0, top: 4),
              child: Text(
                "Virtual",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Vertical Dots decoration
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [_buildDots()],
          ),
          const SizedBox(height: 10),
          const Align(
            alignment: Alignment.centerRight,
            child: Text(
              "1175",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                color: Colors.grey,
              ),
            ),
          ),
          const SizedBox(height: 20),

          _buildCardDetailRow("Exp date", "• • / • •"),
          const SizedBox(height: 8),
          _buildCardDetailRow("CVC", "• • •"),

          const SizedBox(height: 30),
          Row(
            children: [
              Expanded(child: _buildActionButton("View")),
              const SizedBox(width: 12),
              Expanded(child: _buildActionButton("Copy")),
            ],
          ),
        ],
      ),
    );
  }

  // PHYSICAL CARD WIDGET
  Widget _buildPhysicalCard() {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF00D09C), // SadaPay Teal
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D09C).withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Icon(Icons.all_inclusive, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 40),
          // Vertical Dots decoration
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [_buildDots(color: Colors.white)],
          ),
          const SizedBox(height: 10),
          const Align(
            alignment: Alignment.centerRight,
            child: Text(
              "9936",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),

          _buildCardDetailRow("Exp date", "• • / • •", color: Colors.white),
          const SizedBox(height: 8),
          _buildCardDetailRow("CVC", "• • •", color: Colors.white),

          const SizedBox(height: 30),
          Row(
            children: [
              Expanded(child: _buildActionButton("View", isDark: true)),
              const SizedBox(width: 12),
              Expanded(child: _buildActionButton("Copy", isDark: true)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDots({Color color = Colors.grey}) {
    // Simple visual placeholder for the card number masking dots
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          children: List.generate(
            4,
                (i) => Padding(
              padding: const EdgeInsets.only(left: 4),
              child: CircleAvatar(radius: 3, backgroundColor: color),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(
            4,
                (i) => Padding(
              padding: const EdgeInsets.only(left: 4),
              child: CircleAvatar(radius: 3, backgroundColor: color),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(
            4,
                (i) => Padding(
              padding: const EdgeInsets.only(left: 4),
              child: CircleAvatar(radius: 3, backgroundColor: color),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCardDetailRow(
      String label,
      String value, {
        Color color = Colors.grey,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          label,
          style: TextStyle(color: color.withOpacity(0.7), fontSize: 12),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(String label, {bool isDark = false}) {
    return Container(
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF074E40) : Colors.grey.shade600,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
