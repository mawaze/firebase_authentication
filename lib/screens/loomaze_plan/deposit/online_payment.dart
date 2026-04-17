import 'package:flutter/material.dart';
import 'package:loomaze/screens/loomaze_plan/deposit/manual_payment.dart';
import 'package:url_launcher/url_launcher.dart';


class OnlinePaymentScreen extends StatefulWidget {
  const OnlinePaymentScreen({super.key});

  @override
  State<OnlinePaymentScreen> createState() => _OnlinePaymentScreenState();
}

class _OnlinePaymentScreenState extends State<OnlinePaymentScreen> {
  String _selectedPlan = 'Basic';
  String _selectedPaymentMethod = 'Online Payment';

  final List<String> _paymentMethods = ['Online Payment', 'Manual Transfer'];
  final List<String> _plans = ['Basic', 'Grow'];

  final Map<String, Map<String, dynamic>> _planDetails = {
    'Basic': {
      'subtotal': 2016,
      'fee': 0,
      'payable': 2016,
    },
    'Grow': {
      'subtotal': 4020,
      'fee': 0,
      'payable': 4020,
    },
  };

  static const Color _primaryOrange = Color(0xFFE8521A);
  static const Color _lightBg = Color(0xFFEFF4FB);
  static const Color _cardBg = Colors.white;
  static const Color _feeGreen = Color(0xFF22C55E);


 /* // In your Proceed to Safepay button onPressed:
  Future<void> _openSafepay() async {
    final uri = Uri.parse(
      'https://sandbox.api.getsafepay.com/embedded/payment/auth'
          '?environment=sandbox&source=hosted'
          '&tbt=7nk8YaQ304ipB-wc2UHiI2M5IPljV0D9bldrpFQSgCImmFhqhzwG5sas5Lm4DbNxt7TpcVPInw%3D%3D'
          '&tracker=track_e6a100eb-4692-401e-9b14-330fcc9acb94'
          '&redirect_url=https%3A%2F%2Floomaze.com%2Fseller%2Floomaze-plan%2Fdeposit'
          '&cancel_url=https%3A%2F%2Floomaze.com%2Fseller%2Floomaze-plan%2Fdeposit'
          '&order_id=grow',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
*/

  @override
  Widget build(BuildContext context) {
    final plan = _planDetails[_selectedPlan]!;

    return Scaffold(
      appBar: AppBar(
        title: Text('Plan Payment',style: TextStyle(color: Colors.white,fontSize: 25,
            fontWeight: FontWeight.w500),),
        backgroundColor: Colors.deepOrange,
      ),
      backgroundColor: _lightBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 28),
              _buildPaymentMethodToggle(),
              const SizedBox(height: 24),
              _buildPlanSelector(),
              const SizedBox(height: 16),
              _buildOnlineGatewayCard(),
              const SizedBox(height: 16),
              const SizedBox(height: 16),
              _buildPriceSummaryCard(plan),
              const SizedBox(height: 20),
              _buildRedirectInfoCard(),
              const SizedBox(height: 28),
              _buildProceedButton(),
              const SizedBox(height: 12),
              _buildFooterNote(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              'Choose a method and complete your\nLoomaze plan payment',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
                height: 1.4,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFF22C55E),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'Verified Merchant',
              style: TextStyle(
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentMethodToggle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Payment Method',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A2E),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.grey[200]!),
          ),
          padding: const EdgeInsets.all(4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: _paymentMethods.map((method) {
              final isSelected = _selectedPaymentMethod == method;
              return GestureDetector(
                onTap: () {
                  if (method == 'Manual Transfer') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ManualTransferScreen()),
                    );
                  } else {
                    setState(() => _selectedPaymentMethod = method);
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                  decoration: BoxDecoration(
                    color: isSelected ? _primaryOrange : Colors.transparent,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Text(
                    method,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : Colors.grey[600],
                    ),
                  ),
                ),
              );            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildPlanSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '1. Select Plan',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A2E),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.grey[200]!),
            ),
            padding: const EdgeInsets.all(4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: _plans.map((plan) {
                final isSelected = _selectedPlan == plan;
                return GestureDetector(
                  onTap: () => setState(() => _selectedPlan = plan),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 120,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? _primaryOrange
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(26),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      plan,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? Colors.white
                            : Colors.grey[600],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOnlineGatewayCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '2. Online Gateway',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A2E),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.blue),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Safepay',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'You will be redirected to Safepay secure checkout to pay ${_planDetails[_selectedPlan]!['payable']} PKR.',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.black,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPriceSummaryCard(Map<String, dynamic> plan) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFDDE8F5)),
      ),
      child: Column(
        children: [
          _buildSummaryRow('Selected Plan', _selectedPlan.toLowerCase(),
              isLabel: true),
          const SizedBox(height: 10),
          _buildSummaryRow('Subtotal', '${plan['subtotal']} PKR'),
          const SizedBox(height: 10),
          _buildSummaryRow('Fee', '${plan['fee']} PKR', isFee: true),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1, color: Color(0xFFE8EEF6)),
          ),
          _buildSummaryRow('Payable', '${plan['payable']} PKR', isBold: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
      String label,
      String value, {
        bool isBold = false,
        bool isFee = false,
        bool isLabel = false,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            color: isBold ? const Color(0xFF1A1A2E) : Colors.grey[500],
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
            color: isFee
                ? _feeGreen
                : isBold
                ? const Color(0xFF1A1A2E)
                : Colors.grey[700],
          ),
        ),
      ],
    );
  }

  Widget _buildRedirectInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.blue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '3. Redirect to Safepay',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Click the button below to continue secure online payment for your selected plan.',
            style: TextStyle(
              fontSize: 12,
              color: Colors.blue[700],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProceedButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: () {
          //_openSafepay();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryOrange,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: const Text(
          'Proceed to Safepay',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }

  Widget _buildFooterNote() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.info_outline, size: 14, color: Colors.grey[400]),
        const SizedBox(width: 6),
        Text(
          'After payment, you will return from Safepay.',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[400],
          ),
        ),
      ],
    );
  }
}
