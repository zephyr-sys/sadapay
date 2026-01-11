import 'package:flutter/material.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ListItem> items = _generateFakeData();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          "Transaction history",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          if (item is DateHeader) return _buildDateHeader(item);
          if (item is TransactionItem) return _buildTransactionTile(item);
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildDateHeader(DateHeader header) {
    bool isToday = header.date == "Dec 31, 2025";
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            header.date,
            style: TextStyle(
              fontSize: isToday ? 22 : 14,
              fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
              color: isToday ? const Color(0xFF091F33) : Colors.grey,
            ),
          ),
          Text(
            header.dailyTotal,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionTile(TransactionItem txn) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: txn.iconBgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(txn.iconData, color: txn.iconColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    txn.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: Color(0xFF091F33),
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    txn.subtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              txn.amount,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: txn.isPositive
                    ? const Color(0xFF00D09C)
                    : const Color(0xFF091F33),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<ListItem> _generateFakeData() {
    return [
      DateHeader("Dec 31, 2025", "+ Rs. 0.26"),
      TransactionItem(
        title: "Netflix.com Singapore Sgp",
        subtitle: "11:58 PM",
        amount: "Rs. 524.74",
        iconData: Icons.credit_card,
        iconColor: const Color(0xFF29B6F6),
        iconBgColor: const Color(0xFFE1F5FE),
        isPositive: false,
      ),
      TransactionItem(
        title: "MUHAMMAD HAMZA JAMIL",
        subtitle: "9:02 PM",
        amount: "Rs. 25",
        iconData: Icons.arrow_outward,
        iconColor: const Color(0xFFFF7043),
        iconBgColor: const Color(0xFFFFEBE5),
        isPositive: false,
      ),
      TransactionItem(
        title: "MUHAMMAD HAMZA JAMIL",
        subtitle: "8:37 PM",
        amount: "+ Rs. 550",
        iconData: Icons.arrow_downward,
        iconColor: const Color(0xFF00D09C),
        iconBgColor: const Color(0xFFE0F2F1),
        isPositive: true,
      ),
      DateHeader("Dec 29, 2025", "+ Rs. 0"),
      TransactionItem(
        title: "Pso Lahore Pak",
        subtitle: "6:36 PM",
        amount: "Rs. 400",
        iconData: Icons.credit_card,
        iconColor: const Color(0xFF29B6F6),
        iconBgColor: const Color(0xFFE1F5FE),
        isPositive: false,
      ),
    ];
  }
}

abstract class ListItem {}

class DateHeader implements ListItem {
  final String date;
  final String dailyTotal;
  DateHeader(this.date, this.dailyTotal);
}

class TransactionItem implements ListItem {
  final String title;
  final String subtitle;
  final String amount;
  final IconData iconData;
  final Color iconColor;
  final Color iconBgColor;
  final bool isPositive;
  TransactionItem({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.iconData,
    required this.iconColor,
    required this.iconBgColor,
    required this.isPositive,
  });
}
