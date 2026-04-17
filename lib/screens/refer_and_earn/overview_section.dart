import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:loomaze/screens/auth/topBarMsg/top_bar_msg.dart';
import 'package:lucide_icons/lucide_icons.dart';

class OverviewSection extends StatefulWidget {
  const OverviewSection({super.key});

  @override
  State<OverviewSection> createState() => _OverviewSectionState();
}

class _OverviewSectionState extends State<OverviewSection> {
  final String referralLink = 'https://loonmaze.com/auth/seller/signup?ref=LOOMAZEMAWA67139';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Refer & Earn', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepOrange,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ── Subtitle ──────────────────────────────────────────
              Container(
                color: const Color(0xFFF5F5F5),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: const Text(
                  'Earn commissions for every seller you refer.',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ),

              // ── Referral Link Card ─────────────────────────────────
              _sectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Your Referral Link',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text('Share this link to invite sellers.',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 12),
                    // Link box with Copy button
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              referralLink,
                              style: const TextStyle(fontSize: 11, color: Colors.black54),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton.icon(
                            onPressed: () {Clipboard.setData(ClipboardData(text: referralLink));
                            TopMessage.show(
                              context,
                              'Referral link copied!',textColor: Colors.black,
                              icon: Icons.check_circle,
                              iconColor: Colors.green,
                              backgroundColor: Colors.white,
                            );

                            },
                            icon: const Icon(Icons.copy, size: 14, color: Colors.white),
                            label: const Text('Copy', style: TextStyle(color: Colors.white, fontSize: 13)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                              elevation: 0,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Stats row
                    Row(
                      children: [
                        _statCell('Total Earned', 'Rs 0', icon: LucideIcons.coins, isFirst: true),
                        _divider(),
                        _statCell('Referrals', '0'),
                        _divider(),
                        _statCell('Active Sellers', '0'),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // ── Pending / Available Card ───────────────────────────
              _sectionCard(
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Pending
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Pending',
                                style: TextStyle(fontSize: 13, color: Colors.black87)),
                            SizedBox(height: 6),
                            Text('Rs 0',
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      VerticalDivider(color: Colors.grey.shade200, thickness: 1),
                      // Available
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Available',
                                  style: TextStyle(fontSize: 13, color: Colors.black87)),
                              const SizedBox(height: 6),
                              const Text('Rs 0',
                                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 60),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFF4A98A),
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8)),
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                  ),
                                  child: const Text('Withdraw',
                                      style: TextStyle(color: Colors.white, fontSize: 14)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // ── Referred Sellers Table Card ────────────────────────
              _buildTableCard(
                heading: 'Referred Sellers',
                columns: ['Brand', 'Joined', 'Status'],
              ),

              const SizedBox(height: 8),

              // ── Earnings Table Card ────────────────────────────────
              _buildTableCard(
                heading: 'Earnings',
                columns: ['Type', 'Amount', 'Status', 'Created'],
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // ── Helpers ────────────────────────────────────────────────────

  Widget _sectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: child,
    );
  }

  Widget _statCell(String label, String value, {IconData? icon, bool isFirst = false}) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(left: isFirst ? 0 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87)),
            const SizedBox(height: 6),
            Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 16, color: Colors.black54),
                  const SizedBox(width: 2),
                ],
                Text(value,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return Container(width: 1, color: Colors.grey.shade200, margin: const EdgeInsets.symmetric(horizontal: 8));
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