import 'package:flutter/material.dart';



class InvoiceHistoryPage extends StatefulWidget {
  const InvoiceHistoryPage({super.key});

  @override
  State<InvoiceHistoryPage> createState() => _InvoiceHistoryPageState();
}

class InvoiceRecord {
  final String date;
  final String plan;
  final String amount;
  final String status;
  final String type;

  const InvoiceRecord({
    required this.date,
    required this.plan,
    required this.amount,
    required this.status,
    required this.type,
  });
}

enum SortColumn { date, amount, none }

enum SortOrder { asc, desc }

class _HeaderConfig {
  final String label;
  final int flex;
  final SortColumn? sortColumn;
  final bool sortable;

  const _HeaderConfig(this.label,
      {required this.flex, this.sortColumn, this.sortable = false});
}

class _InvoiceHistoryPageState extends State<InvoiceHistoryPage> {
  SortColumn _sortColumn = SortColumn.none;
  SortOrder _sortOrder = SortOrder.asc;

  // Sample data — replace with real data or leave empty to show "No data"
  final List<InvoiceRecord> _records = const [
    // Uncomment to test with data:
    // InvoiceRecord(date: 'Mar 01, 2026', plan: 'Pro Plan', amount: '\$49.00', status: 'Paid', type: 'Subscription'),
    // InvoiceRecord(date: 'Feb 01, 2026', plan: 'Pro Plan', amount: '\$49.00', status: 'Paid', type: 'Subscription'),
  ];

  void _toggleSort(SortColumn column) {
    setState(() {
      if (_sortColumn == column) {
        _sortOrder =
        _sortOrder == SortOrder.asc ? SortOrder.desc : SortOrder.asc;
      } else {
        _sortColumn = column;
        _sortOrder = SortOrder.asc;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF2F5),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _buildTitle(),
            const SizedBox(height: 20),
            _buildTableCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Row(
      children: [
        Container(
          width: 6,
          height: 28,
          decoration: BoxDecoration(
            color: const Color(0xFFE8654A),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'Invoice History',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A2E),
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildTableCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildTableHeader(),
          const Divider(height: 1, color: Color(0xFFEEF0F4)),
          _records.isEmpty ? _buildEmptyState() : _buildTableRows(),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    final headers = [
      _HeaderConfig('Date', flex: 3, sortColumn: SortColumn.date, sortable: true),
      _HeaderConfig('Plan', flex: 2),
      _HeaderConfig('Amount', flex: 3, sortColumn: SortColumn.amount, sortable: true),
      _HeaderConfig('Status', flex: 2),
      _HeaderConfig('Type', flex: 2),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF8F9FB),
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (int i = 0; i < headers.length; i++) ...[
              if (i > 0)
                Container(
                  width: 1,
                  color: const Color(0xFFE4E7EC),
                ),
              _buildHeaderCell(headers[i], isFirst: i == 0, isLast: i == headers.length - 1),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCell(
      _HeaderConfig config, {
        bool isFirst = false,
        bool isLast = false,
      }) {
    final isActive = config.sortColumn != null && _sortColumn == config.sortColumn;

    return Expanded(
      flex: config.flex,
      child: GestureDetector(
        onTap: config.sortable && config.sortColumn != null
            ? () => _toggleSort(config.sortColumn!)
            : null,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          child: Row(
            children: [
              Flexible(
                child: Text(
                  config.label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: isActive
                        ? const Color(0xFFE8654A)
                        : const Color(0xFF6B7280),
                    letterSpacing: 0.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (config.sortable) ...[
                const SizedBox(width: 2),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.arrow_drop_up,
                      size: 12,
                      color: (isActive && _sortOrder == SortOrder.asc)
                          ? const Color(0xFFE8654A)
                          : const Color(0xFFBCC0C8),
                    ),
                    Icon(
                      Icons.arrow_drop_down,
                      size: 12,
                      color: (isActive && _sortOrder == SortOrder.desc)
                          ? const Color(0xFFE8654A)
                          : const Color(0xFFBCC0C8),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _InboxIcon(),
            const SizedBox(height: 12),
            const Text(
              'No data',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFFB0B7C3),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableRows() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _records.length,
      separatorBuilder: (_, __) =>
      const Divider(height: 1, color: Color(0xFFF0F2F5)),
      itemBuilder: (context, index) {
        final record = _records[index];
        return _buildTableRow(record, index);
      },
    );
  }

  Widget _buildTableRow(InvoiceRecord record, int index) {
    final cells = [
      _RowCell(child: Text(record.date, style: _rowTextStyle), flex: 3),
      _RowCell(
          child: Text(record.plan,
              style: _rowTextStyle, overflow: TextOverflow.ellipsis),
          flex: 2),
      _RowCell(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(record.amount,
                style: _rowTextStyle.copyWith(fontWeight: FontWeight.w500)),
          ),
          flex: 3),
      _RowCell(
          child: Align(
            alignment: Alignment.centerLeft,
            child: _buildStatusBadge(record.status),
          ),
          flex: 2),
      _RowCell(
          child: Text(record.type,
              style: _rowTextStyle, overflow: TextOverflow.ellipsis),
          flex: 2),
    ];

    return Container(
      color: index.isEven ? Colors.white : const Color(0xFFFAFBFC),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (int i = 0; i < cells.length; i++) ...[
              if (i > 0)
                Container(width: 1, color: const Color(0xFFE4E7EC)),
              Expanded(
                flex: cells[i].flex,
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                  child: cells[i].child,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  static const _rowTextStyle = TextStyle(fontSize: 11, color: Color(0xFF374151));


  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'paid':
        bgColor = const Color(0xFFD1FAE5);
        textColor = const Color(0xFF065F46);
        break;
      case 'pending':
        bgColor = const Color(0xFFFEF3C7);
        textColor = const Color(0xFF92400E);
        break;
      case 'failed':
        bgColor = const Color(0xFFFEE2E2);
        textColor = const Color(0xFF991B1B);
        break;
      default:
        bgColor = const Color(0xFFF3F4F6);
        textColor = const Color(0xFF6B7280);
    }

    return IntrinsicWidth(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          status,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: textColor,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }
}

class _RowCell {
  final Widget child;
  final int flex;
  const _RowCell({required this.child, required this.flex});
}

/// Custom inbox/tray icon painter to match the screenshot
class _InboxIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(48, 48),
      painter: _InboxIconPainter(),
    );
  }
}

class _InboxIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD1D5DB)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    // Tray body
    final bodyPath = Path()
      ..moveTo(w * 0.1, h * 0.55)
      ..lineTo(w * 0.1, h * 0.85)
      ..lineTo(w * 0.9, h * 0.85)
      ..lineTo(w * 0.9, h * 0.55);
    canvas.drawPath(bodyPath, paint);

    // Tray top rim
    canvas.drawLine(
      Offset(w * 0.1, h * 0.55),
      Offset(w * 0.3, h * 0.55),
      paint,
    );
    canvas.drawLine(
      Offset(w * 0.7, h * 0.55),
      Offset(w * 0.9, h * 0.55),
      paint,
    );

    // Arc in the middle of the rim
    final arcRect = Rect.fromCenter(
      center: Offset(w * 0.5, h * 0.55),
      width: w * 0.4,
      height: h * 0.25,
    );
    canvas.drawArc(arcRect, 0, 3.14159, false, paint);

    // Document lines inside the tray
    canvas.drawLine(
      Offset(w * 0.3, h * 0.35),
      Offset(w * 0.7, h * 0.35),
      paint,
    );
    canvas.drawLine(
      Offset(w * 0.35, h * 0.45),
      Offset(w * 0.65, h * 0.45),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
