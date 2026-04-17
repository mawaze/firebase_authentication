import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../model/viewModel/delivery_date_viewmodel.dart';

// ── Constants ──────────────────────────────────────────────────────────────────
const _accent     = Color(0xFFE8654A);
const _bg         = Color(0xFFF3F4F6);
const _cardShadow = BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 2));

class DeliveryDateEstimatePage extends StatelessWidget {
  const DeliveryDateEstimatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DeliveryDateViewModel(),
      child: const _DeliveryDateView(),
    );
  }
}

class _DeliveryDateView extends StatelessWidget {
  const _DeliveryDateView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [

            //place your breadcrumb here
            SizedBox(height: 16),
            _DeliveryCard(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() => AppBar(
    backgroundColor: Colors.white,
    elevation: 1,
    shadowColor: const Color(0xFFE5E7EB),
    titleSpacing: 16,
    title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Delivery Date Estimate',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF111827))),
      Text('Update your delivery estimation in days',
          style: TextStyle(fontSize: 10, color: Colors.grey[500])),
    ]),
  );
}

// ── Breadcrumb ──────────────────────────────────────────────────────────────────
// Enter your breadcrumb code here



// ── Main Card ───────────────────────────────────────────────────────────────────
class _DeliveryCard extends StatelessWidget {
  const _DeliveryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [_cardShadow],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
        Text('Delivery Date Setting',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF111827))),
        SizedBox(height: 10),
        _InfoBanner(),
        SizedBox(height: 24),
        _TimelineRow(),
        SizedBox(height: 28),
        _GapInputRow(),
        SizedBox(height: 20),
        _SaveButton(),
      ]),
    );
  }
}

// ── Info Banner ─────────────────────────────────────────────────────────────────
class _InfoBanner extends StatelessWidget {
  const _InfoBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF9C3),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: const Text(
        'Give shipping and delivery date gap according to order placed day',
        style: TextStyle(fontSize: 12, color: Color(0xFF92400E)),
      ),
    );
  }
}

// ── Timeline Row ────────────────────────────────────────────────────────────────
class _TimelineRow extends StatelessWidget {
  const _TimelineRow();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<DeliveryDateViewModel>();

    return Row(
      children: [
        _TimelineStep(
          icon: Icons.shopping_cart_outlined,
          label: 'Place Order',
          dateLabel: vm.placedDateLabel,
          iconColor: const Color(0xFF374151),
        ),
        const _TimelineLine(),
        _TimelineStep(
          icon: Icons.local_shipping_outlined,
          label: 'Shipping',
          dateLabel: vm.shippingDateLabel,
          iconColor: const Color(0xFF374151),
        ),
        const _TimelineLine(),
        _TimelineStep(
          icon: Icons.check_circle_outline,
          label: 'Delivered',
          dateLabel: vm.deliveryDateLabel,
          iconColor: Colors.green,
        ),
      ],
    );
  }
}

class _TimelineStep extends StatelessWidget {
  final IconData icon;
  final String label;
  final String dateLabel;
  final Color iconColor;

  const _TimelineStep({
    required this.icon,
    required this.label,
    required this.dateLabel,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Icon(icon, size: 28, color: iconColor),
      const SizedBox(height: 6),
      Text(label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF374151))),
      const SizedBox(height: 2),
      Text(dateLabel,
          style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
    ]);
  }
}

class _TimelineLine extends StatelessWidget {
  const _TimelineLine();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 1.5,
        margin: const EdgeInsets.only(bottom: 30),
        color: const Color(0xFFD1D5DB),
      ),
    );
  }
}

// ── Gap Input Row ───────────────────────────────────────────────────────────────
class _GapInputRow extends StatelessWidget {
  const _GapInputRow();

  @override
  Widget build(BuildContext context) {
    final vm = context.read<DeliveryDateViewModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _GapInputField(
          label: 'Shipping Gap',
          subtitle: '(In Days)',
          initialValue: vm.shippingGap,
          onChanged: vm.setShippingGap,
        ),
        const SizedBox(height: 16),
        _GapInputField(
          label: 'Delivery Gap',
          subtitle: '(In Days)',
          initialValue: vm.deliveryGap,
          onChanged: vm.setDeliveryGap,
        ),
      ],
    );
  }
}

class _GapInputField extends StatefulWidget {
  final String label;
  final String subtitle;
  final int initialValue;
  final ValueChanged<int> onChanged;

  const _GapInputField({
    required this.label,
    required this.subtitle,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  State<_GapInputField> createState() => _GapInputFieldState();
}

class _GapInputFieldState extends State<_GapInputField> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.initialValue.toString());
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _onChanged(String val) {
    final parsed = int.tryParse(val);
    if (parsed != null && parsed >= 0) {
      widget.onChanged(parsed);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(widget.label,
                style: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
            Text(widget.subtitle,
                style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
          ]),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 70,
          child: TextField(
            controller: _ctrl,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: _onChanged,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: _accent, width: 1.5),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Save Button ─────────────────────────────────────────────────────────────────
class _SaveButton extends StatelessWidget {
  const _SaveButton();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: ElevatedButton(
        onPressed: () => context.read<DeliveryDateViewModel>().saveChanges(),
        style: ElevatedButton.styleFrom(
          backgroundColor: _accent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
        child: const Text('Save Changes', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      ),
    );
  }
}