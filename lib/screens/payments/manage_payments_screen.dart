import 'package:flutter/material.dart';

class ManagePaymentsScreen extends StatefulWidget {
  const ManagePaymentsScreen({super.key});

  @override
  State<ManagePaymentsScreen> createState() => _ManagePaymentsScreenState();
}

class _ManagePaymentsScreenState extends State<ManagePaymentsScreen> {
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = false;
  List<Map<String, dynamic>> _allPayments = [];
  List<Map<String, dynamic>> _payments = [];

  @override
  void initState() {
    super.initState();
    _loadPayments();
  }

  void _loadPayments() async {
    setState(() => _isLoading = true);

    await Future.delayed(const Duration(milliseconds: 500));

    _allPayments = [

    ];

    _payments = List.from(_allPayments);

    setState(() => _isLoading = false);
  }

  void _onSearch() {
    final query = _searchController.text.trim().toLowerCase();

    setState(() {
      if (query.isEmpty) {
        _payments = List.from(_allPayments);
      } else {
        _payments = _allPayments
            .where((payment) =>
            (payment['order_id'] ?? '').toString().toLowerCase().contains(query))
            .toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  static const List<String> _columns = [
    'ORDER ID',
    'PAYMENT METHOD',
    'GATEWAY',
    'TRANSACTION ID',
    'TRANSACTION SS',
    'AMOUNT (USD)',
    'STATUS',
    'ACTIONS',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBreadcrumbAndSearch(),
                    const SizedBox(height: 16),
                    _buildNoticeBanner(),
                    const SizedBox(height: 12),
                    _buildTable(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Header ───────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Manage Payments',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Monitor, manage and control all the payments received on your store.',
            style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
          ),
        ],
      ),
    );
  }

  // ── Search ───────────────────────────────────────────────────────────────

  Widget _buildBreadcrumbAndSearch() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 42,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onSubmitted: (_) => _onSearch(),
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: 'Search by order id',
                      hintStyle: TextStyle(
                        fontSize: 13,
                        color: Color(0xFFADB5BD),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(6),
                        ),
                        borderSide: BorderSide(color: Color(0xFFD1D5DB)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(6),
                        ),
                        borderSide: BorderSide(color: Color(0xFFD1D5DB)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(6),
                        ),
                        borderSide: BorderSide(color: Color(0xFF2196F3)),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 42,
                  child: ElevatedButton.icon(
                    onPressed: _onSearch,
                    icon: const Icon(Icons.search, size: 16, color: Colors.white),
                    label: const Text(
                      'Search',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2196F3),
                      elevation: 0,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.horizontal(
                          right: Radius.circular(6),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── Notice Banner ────────────────────────────────────────────────────────

  Widget _buildNoticeBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF9C4),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFFFE082)),
      ),
      child: const Text(
        'Gateway, Transaction ID and Transaction SS columns are for online payment purpose',
        style: TextStyle(fontSize: 13, color: Color(0xFF7B6000)),
      ),
    );
  }

  // ── Table ────────────────────────────────────────────────────────────────

  Widget _buildTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: 1150,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              // Header row
              Container(
                color: const Color(0xFFEFF6FF),
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                child: Row(
                  children: const [
                    _HeaderCell('ORDER ID', width: 100),
                    _HeaderCell('PAYMENT METHOD', width: 150),
                    _HeaderCell('GATEWAY', width: 120),
                    _HeaderCell('TRANSACTION ID', width: 160),
                    _HeaderCell('TRANSACTION SS', width: 160),
                    _HeaderCell('AMOUNT (USD)', width: 120),
                    _HeaderCell('STATUS', width: 120),
                    _HeaderCell('ACTIONS', width: 80),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0xFFE5E7EB)),

              // Body
              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.all(40),
                  child: CircularProgressIndicator(color: Color(0xFF2196F3)),
                )
              else if (_payments.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: Text(
                      'No payment found!',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFFEF4444),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
              else
                ...List.generate(_payments.length, (i) {
                  final p = _payments[i];
                  return Container(
                    color: i.isEven ? Colors.white : const Color(0xFFF9FAFB),
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    child: Row(
                      children: [
                        _BodyCell(
                          width: 100,
                          child: _cell(p['order_id'] ?? '', bold: true),
                        ),
                        _BodyCell(
                          width: 150,
                          child: _cell(p['payment_method'] ?? ''),
                        ),
                        _BodyCell(
                          width: 120,
                          child: _cell(p['gateway'] ?? '—'),
                        ),
                        _BodyCell(
                          width: 160,
                          child: _cell(p['transaction_id'] ?? '—'),
                        ),
                        _BodyCell(
                          width: 160,
                          child: _cell(p['transaction_ss'] ?? '—'),
                        ),
                        _BodyCell(
                          width: 120,
                          child: _cell(
                            '\$${(p['amount'] as num).toStringAsFixed(2)}',
                            bold: true,
                          ),
                        ),
                        _BodyCell(
                          width: 120,
                          child: _statusBadge(p['status'] ?? ''),
                        ),
                        _BodyCell(
                          width: 80,
                          child: PopupMenuButton<String>(
                            icon: const Icon(
                              Icons.more_horiz,
                              size: 18,
                              color: Color(0xFF6B7280),
                            ),
                            onSelected: (value) {
                              if (value == 'delete') {
                                _deletePayment(i);
                              }
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: 'delete',
                                child: Text('Delete'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }

  void _deletePayment(int index) {
    final deleted = _payments[index];

    setState(() {
      _allPayments.removeWhere((e) => e['order_id'] == deleted['order_id']);
      _payments.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${deleted['order_id']} deleted successfully'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _cell(String text, {bool bold = false}) {
    return Text(
      text,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 13,
        color: const Color(0xFF374151),
        fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _statusBadge(String status) {
    final (bg, fg) = switch (status.toLowerCase()) {
      'completed' => (const Color(0xFFDCFCE7), const Color(0xFF16A34A)),
      'pending' => (const Color(0xFFFEF9C3), const Color(0xFFB45309)),
      'failed' => (const Color(0xFFFEE2E2), const Color(0xFFDC2626)),
      _ => (const Color(0xFFF3F4F6), const Color(0xFF6B7280)),
    };

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          status,
          style: TextStyle(
            fontSize: 11,
            color: fg,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ── Helper Widgets ─────────────────────────────────────────────────────────

class _HeaderCell extends StatelessWidget {
  final String label;
  final double width;

  const _HeaderCell(this.label, {required this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: Color(0xFF2196F3),
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _BodyCell extends StatelessWidget {
  final Widget child;
  final double width;

  const _BodyCell({
    required this.child,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: child,
    );
  }
}