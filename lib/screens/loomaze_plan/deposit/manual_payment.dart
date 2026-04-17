import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:loomaze/screens/loomaze_plan/deposit/online_payment.dart';
import 'package:image_picker/image_picker.dart';


//  MANUAL TRANSFER SCREEN
class ManualTransferScreen extends StatefulWidget {
  const ManualTransferScreen({super.key});

  @override
  State<ManualTransferScreen> createState() => _ManualTransferScreenState();
}

class _ManualTransferScreenState extends State<ManualTransferScreen> {
  String _selectedPlan = 'Basic';
  String _selectedPaymentMethod = 'Manual Transfer';

  /// Simulated picked file name — replace with XFile from image_picker
  String? _pickedFileName;

  static const Color _primaryOrange = Color(0xFFE8521A);
  static const Color _lightBg = Color(0xFFEFF4FB);
  static const Color _feeGreen = Color(0xFF22C55E);

  final List<String> _paymentMethods = ['Online Payment', 'Manual Transfer'];
  final List<String> _plans = ['Basic', 'Grow'];

  final Map<String, Map<String, dynamic>> _planDetails = {
    'Basic': {'subtotal': 2016, 'fee': 0, 'payable': 2016},
    'Grow': {'subtotal': 4020, 'fee': 0, 'payable': 4020},
  };

  static const Map<String, String> _bankDetails = {
    'Title': 'Loomaze',
    'Bank': 'Meezan',
    'Account Number': '04020113972145',
    'IBAN': 'PK25MEZN00040201139721 45',
  };

  void _onCopy(String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied to clipboard'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1A1A2E),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ── Opens the bottom sheet picker popup ────────────────────────────────────
  Future<void> _showUploadBottomSheet() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() => _pickedFileName = file.name);
    }
  }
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
              const SizedBox(height: 28),
              _buildPlanSelector(),
              const SizedBox(height: 16),
              _buildPriceSummaryCard(plan),
              const SizedBox(height: 24),
              _buildBeneficiarySection(),
              const SizedBox(height: 24),
              _buildUploadSection(),
              const SizedBox(height: 28),
              _buildCompleteDepositButton(),
              const SizedBox(height: 12),
              _buildFooterNote(),
            ],
          ),
        ),
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────────────────────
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

  // ── Payment Method Toggle ─────────────────────────────────────────────────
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
                  if (method == 'Online Payment') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const OnlinePaymentScreen()),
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
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // ── 1. Select Plan — centered ─────────────────────────────────────────────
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

  // ── Price Summary ─────────────────────────────────────────────────────────
  Widget _buildPriceSummaryCard(Map<String, dynamic> plan) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFDDE8F5)),
      ),
      child: Column(
        children: [
          _summaryRow('Selected Plan', _selectedPlan.toLowerCase()),
          const SizedBox(height: 10),
          _summaryRow('Subtotal', '${plan['subtotal']} PKR'),
          const SizedBox(height: 10),
          _summaryRow('Fee', '${plan['fee']} PKR', isFee: true),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1, color: Color(0xFFE8EEF6)),
          ),
          _summaryRow('Payable', '${plan['payable']} PKR', isBold: true),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value,
      {bool isBold = false, bool isFee = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
              color:
              isBold ? const Color(0xFF1A1A2E) : Colors.grey[500],
            )),
        Text(value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
              color: isFee
                  ? _feeGreen
                  : isBold
                  ? const Color(0xFF1A1A2E)
                  : Colors.grey[700],
            )),
      ],
    );
  }

  // ── 2. Beneficiary Details ────────────────────────────────────────────────
  Widget _buildBeneficiarySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '2. Beneficiary Details',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A2E),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFE8521A), Color(0xFFCF3D08)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: _primaryOrange.withOpacity(0.28),
                blurRadius: 22,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.verified,
                        color: Colors.white, size: 18),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Verified Merchant Account',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ..._bankDetails.entries.map((entry) {
                final isCopyable = entry.key == 'Account Number' ||
                    entry.key == 'IBAN';
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(entry.key,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withOpacity(0.72),
                          )),
                      Row(
                        children: [
                          Text(entry.value,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              )),
                          if (isCopyable) ...[
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () =>
                                  _onCopy(entry.key, entry.value),
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color:
                                  Colors.white.withOpacity(0.18),
                                  borderRadius:
                                  BorderRadius.circular(6),
                                ),
                                child: const Icon(
                                    Icons.copy_rounded,
                                    color: Colors.white,
                                    size: 12),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                );
              }),
              Container(
                  height: 1,
                  color: Colors.white.withOpacity(0.2)),
              const SizedBox(height: 14),
              Text(
                'Use these details to transfer funds via bank or mobile app',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white.withOpacity(0.7),
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── 3. Upload Proof ───────────────────────────────────────────────────────
  Widget _buildUploadSection() {
    final hasFile = _pickedFileName != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '3. Upload Proof',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A2E),
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: _showUploadBottomSheet,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
                vertical: 26, horizontal: 16),
            decoration: BoxDecoration(
              color:
              hasFile ? const Color(0xFFFFF4EF) : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: hasFile
                    ? _primaryOrange.withOpacity(0.5)
                    : const Color(0xFFDDE8F5),
                width: 1.5,
              ),
            ),
            child: hasFile
                ? Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: _primaryOrange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                      Icons.insert_drive_file_rounded,
                      color: _primaryOrange,
                      size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        _pickedFileName!,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A1A2E),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text('Tap to change',
                          style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[500])),
                    ],
                  ),
                ),
                const Icon(Icons.check_circle_rounded,
                    color: _primaryOrange, size: 22),
              ],
            )
                : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.cloud_upload_outlined,
                    size: 36, color: Colors.grey[400]),
                const SizedBox(height: 8),
                Text('Upload bank payment receipt',
                    style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[500])),
                const SizedBox(height: 4),
                Text('Tap to upload',
                    style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[400])),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── Complete Deposit Button ───────────────────────────────────────────────
  Widget _buildCompleteDepositButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: _pickedFileName != null ? () {} : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryOrange,
          disabledBackgroundColor: _primaryOrange.withOpacity(0.4),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
        ),
        child: const Text(
          'Complete Deposit',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  // ── Footer ────────────────────────────────────────────────────────────────
  Widget _buildFooterNote() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.info_outline, size: 14, color: Colors.grey[400]),
        const SizedBox(width: 6),
        Text('Manual verification may take 1-2 days',
            style: TextStyle(fontSize: 12, color: Colors.grey[400])),
      ],
    );
  }
}
