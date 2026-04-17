import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WithdrawRequests extends StatefulWidget {
  const WithdrawRequests({super.key});

  @override
  State<WithdrawRequests> createState() => _WithdrawRequestsState();
}

class _WithdrawRequestsState extends State<WithdrawRequests> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Refer & Earn',style: TextStyle(color: Colors.white), ),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
        child: Column(
          children: [
            _buildTableCard(
                heading: 'Withdraw Requests',
                columns: ['Account Holder','Amount','Bank','Account/IBAN','Status'])
          ],
        ),
      ),
    );

  }

  Widget _buildTableCard({
    required String heading,
    required List<String> columns,
  }) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Heading
          Text(heading,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          // Column headers row
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: columns.map((col) {
                return Expanded(
                  child: Text(col,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87)),
                );
              }).toList(),
            ),
          ),

          // Empty state
          const SizedBox(height: 32),
          Center(
            child: Column(
              children: [
                Icon(Icons.inbox_outlined, size: 44, color: Colors.grey.shade300),
                const SizedBox(height: 8),
                Text('No data',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade400)),
              ],
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

}
