import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// MODELS


enum ShippingType { free, fixedPrice, byWeight }

class PaymentMethod {
  final String bankName;
  final String accountName;
  final String accountNumber;

  PaymentMethod({
    required this.bankName,
    required this.accountName,
    required this.accountNumber,
  });
}

// VIEWMODELS


class ShippingViewModel extends ChangeNotifier {
  ShippingType _selectedType = ShippingType.free;
  String _fixedAmount = '';
  String _freeDeliveryAbove = '';
  String _amountPerKg = '';
  String _weightFreeDeliveryAbove = '';

  ShippingType get selectedType => _selectedType;
  String get fixedAmount => _fixedAmount;
  String get freeDeliveryAbove => _freeDeliveryAbove;
  String get amountPerKg => _amountPerKg;
  String get weightFreeDeliveryAbove => _weightFreeDeliveryAbove;

  void selectType(ShippingType type) {
    _selectedType = type;
    notifyListeners();
  }

  void updateFixedAmount(String value) {
    _fixedAmount = value;
    notifyListeners();
  }

  void updateFreeDeliveryAbove(String value) {
    _freeDeliveryAbove = value;
    notifyListeners();
  }

  void updateAmountPerKg(String value) {
    _amountPerKg = value;
    notifyListeners();
  }

  void updateWeightFreeDeliveryAbove(String value) {
    _weightFreeDeliveryAbove = value;
    notifyListeners();
  }

  void save() {
    debugPrint('Saving shipping type: $_selectedType');
  }
}

class PaymentMethodsViewModel extends ChangeNotifier {
  bool _cashOnDelivery = true;
  final List<PaymentMethod> _onlineMethods = [];

  bool get cashOnDelivery => _cashOnDelivery;
  List<PaymentMethod> get onlineMethods => List.unmodifiable(_onlineMethods);

  void toggleCashOnDelivery(bool value) {
    _cashOnDelivery = value;
    notifyListeners();
  }

  void addMethod(PaymentMethod method) {
    _onlineMethods.add(method);
    notifyListeners();
  }

  void removeMethod(int index) {
    _onlineMethods.removeAt(index);
    notifyListeners();
  }

  void save() {
    debugPrint('Saving payment methods...');
  }
}

// COLORS


class AppColors {
  static const orange = Color(0xFFE8502A);
  static const activeTab = Color(0xFF3A78C9);
  static const activeTabBg = Color(0xFFE8F0FB);
  static const activeTabBorder = Color(0xFF5B9BD5);
  static const hintOrange = Color(0xFFE8A020);
  static const freeBg = Color(0xFFEAFAF1);
  static const freeText = Color(0xFF27AE60);
  static const emptyBg = Color(0xFFDDE8FB);
  static const emptyText = Color(0xFF5B8FD4);
  static const border = Color(0xFFDDDDDD);
  static const label = Color(0xFF222222);
  static const inputHint = Color(0xFF999999);
  static const cardBg = Color(0xFFFFFFFF);
  static const scaffoldBg = Color(0xFFF0F2F5);
  static const createBtn = Color(0xFF2196F3);
  static const textColor = Color(0xFFDDDDDD);
}


// MAIN SCREEN


class ShippingChargesScreen extends StatefulWidget {
  const ShippingChargesScreen({super.key});

  @override
  State<ShippingChargesScreen> createState() => _ShippingChargesScreenState();
}

class _ShippingChargesScreenState extends State<ShippingChargesScreen> {
  final _shippingVm = ShippingViewModel();
  final _paymentVm = PaymentMethodsViewModel();

  final _fixedAmountController = TextEditingController();
  final _freeDeliveryController = TextEditingController();
  final _amountPerKgController = TextEditingController();
  final _weightFreeDeliveryController = TextEditingController();

  @override
  void dispose() {
    _fixedAmountController.dispose();
    _freeDeliveryController.dispose();
    _amountPerKgController.dispose();
    _weightFreeDeliveryController.dispose();
    _shippingVm.dispose();
    _paymentVm.dispose();
    super.dispose();
  }

  void _openAddMethodSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _AddMethodSheet(
        onAdd: (method) => _paymentVm.addMethod(method),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.orange,
        title: Text('Delivery Charges',style: TextStyle(color: AppColors.textColor,fontWeight: FontWeight.w500),),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // ── Shipping Charges Card ──
              ListenableBuilder(
                listenable: _shippingVm,
                builder: (context, _) => _buildShippingCard(),
              ),
              const SizedBox(height: 20),
              // ── Payment Methods Card ──
              ListenableBuilder(
                listenable: _paymentVm,
                builder: (context, _) => _buildPaymentCard(),
              ),
            ],
          ),
        ),
      ),
    );
  }


  // SHIPPING CARD


  Widget _buildShippingCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardTitle('Shipping Charges'),
          const SizedBox(height: 18),
          _buildTabs(),
          const SizedBox(height: 24),
          _buildShippingPanel(),
          const SizedBox(height: 20),
          _saveButton(() {
            _shippingVm.save();
            _showSnackbar('Shipping settings saved!');
          }),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Row(
      spacing: 6,
      children: [
        _tabButton('FREE', ShippingType.free),
        _tabButton('Fixed Price', ShippingType.fixedPrice),
        _tabButton('By Weight', ShippingType.byWeight),
      ],
    );
  }

  Widget _tabButton(String label, ShippingType type) {
    final isActive = _shippingVm.selectedType == type;
    return GestureDetector(
      onTap: () => _shippingVm.selectType(type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isActive ? AppColors.activeTabBg : Colors.white,
          border: Border.all(
            color: isActive ? AppColors.activeTabBorder : AppColors.border,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? AppColors.activeTab : const Color(0xFF444444),
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildShippingPanel() {
    switch (_shippingVm.selectedType) {
      case ShippingType.free:
        return _buildFreePanel();
      case ShippingType.fixedPrice:
        return _buildFixedPricePanel();
      case ShippingType.byWeight:
        return _buildByWeightPanel();
    }
  }

  Widget _buildFreePanel() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.freeBg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        'The shipping is free on your website',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.freeText,
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      ),
    );
  }

  Widget _buildFixedPricePanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _inputLabel('Amount'),
        const SizedBox(height: 8),
        _inputField(
          controller: _fixedAmountController,
          hint: 'Enter your fixed delivery charges',
          keyboardType: TextInputType.number,
          onChanged: _shippingVm.updateFixedAmount,
        ),
        const SizedBox(height: 16),
        const Text(
          'Enter price of order on which you will offer free delivery. '
              "Leave it blank if you don't want to offer",
          style: TextStyle(
            color: AppColors.hintOrange,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        _inputLabel('Free Delivery Above'),
        const SizedBox(height: 8),
        _inputField(
          controller: _freeDeliveryController,
          hint: 'Enter amount e.g., Free delivery above order of \$5000',
          onChanged: _shippingVm.updateFreeDeliveryAbove,
        ),
      ],
    );
  }

  Widget _buildByWeightPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _inputLabel('Amount Per KG'),
        const SizedBox(height: 8),
        _inputField(
          controller: _amountPerKgController,
          hint: 'Enter amount per kg e.g, \$1 per kg',
          keyboardType: TextInputType.number,
          onChanged: _shippingVm.updateAmountPerKg,
        ),
        const SizedBox(height: 16),
        const Text(
          'Enter price of order on which you will offer free delivery. '
              "Leave it blank if you don't want to offer",
          style: TextStyle(
            color: AppColors.hintOrange,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        _inputLabel('Free Delivery Above'),
        const SizedBox(height: 8),
        _inputField(
          controller: _weightFreeDeliveryController,
          hint: 'Enter amount e.g., Free delivery above order of \$5000',
          onChanged: _shippingVm.updateWeightFreeDeliveryAbove,
        ),
      ],
    );
  }


  // PAYMENT METHODS CARD


  Widget _buildPaymentCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardTitle('Payment Methods'),
          const SizedBox(height: 20),

          // Cash on Delivery
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Cash On Delivery',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.label,
                ),
              ),
              Switch(
                value: _paymentVm.cashOnDelivery,
                onChanged: _paymentVm.toggleCashOnDelivery,
                activeColor: Colors.white,
                activeTrackColor: AppColors.createBtn,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Online Methods header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Online Methods',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.label,
                ),
              ),
              GestureDetector(
                onTap: _openAddMethodSheet,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.orange,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    children: [
                      Text(
                        'Add Method ',
                        style: TextStyle(
                          color: AppColors.orange,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      Icon(Icons.add, color: AppColors.orange, size: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Empty state or list
          _paymentVm.onlineMethods.isEmpty
              ? _buildEmptyState()
              : _buildMethodsList(),

          const SizedBox(height: 20),
          _saveButton(() {
            _paymentVm.save();
            _showSnackbar('Payment settings saved!');
          }),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.emptyBg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        'No online method added yet to receive payments',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.emptyText,
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildMethodsList() {
    return Column(
      children: List.generate(_paymentVm.onlineMethods.length, (i) {
        final method = _paymentVm.onlineMethods[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border, width: 1.5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              const Icon(Icons.account_balance,
                  color: AppColors.emptyText, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      method.bankName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: AppColors.label,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${method.accountName} • ${method.accountNumber}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF777777),
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => _paymentVm.removeMethod(i),
                child: const Icon(Icons.delete_outline,
                    color: Color(0xFFEE4444), size: 20),
              ),
            ],
          ),
        );
      }),
    );
  }


  // SHARED HELPERS


  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: child,
    );
  }

  Widget _cardTitle(String text) => Text(
    text,
    style: const TextStyle(
      color: AppColors.orange,
      fontSize: 18,
      fontWeight: FontWeight.w700,
    ),
  );

  Widget _saveButton(VoidCallback onPressed) {
    return Align(
      alignment: Alignment.centerRight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.orange,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Save',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
    );
  }

  Widget _inputLabel(String text) => Text(
    text,
    style: const TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: AppColors.label,
    ),
  );

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    ValueChanged<String>? onChanged,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      onChanged: onChanged,
      style: const TextStyle(fontSize: 13, color: Color(0xFF333333)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.inputHint, fontSize: 13),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 8,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: AppColors.activeTabBorder,
            width: 1.5,
          ),
        ),
      ),
    );
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

}

// ADD METHOD BOTTOM SHEET


class _AddMethodSheet extends StatefulWidget {
  final void Function(PaymentMethod) onAdd;

  const _AddMethodSheet({required this.onAdd});

  @override
  State<_AddMethodSheet> createState() => _AddMethodSheetState();
}

class _AddMethodSheetState extends State<_AddMethodSheet> {
  final _bankNameController = TextEditingController();
  final _accountNameController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _bankNameController.dispose();
    _accountNameController.dispose();
    _accountNumberController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onAdd(
        PaymentMethod(
          bankName: _bankNameController.text.trim(),
          accountName: _accountNameController.text.trim(),
          accountNumber: _accountNumberController.text.trim(),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, scrollController) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFDDDDDD),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Add New Payment Method',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF222222),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.close,
                          size: 22, color: Color(0xFF555555)),
                    ),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Divider(height: 1, color: Color(0xFFEEEEEE)),
              ),

              // Form fields
              SafeArea(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sheetLabel('Bank Name *'),
                      const SizedBox(height: 8),
                      _sheetField(
                        controller: _bankNameController,
                        hint: 'Enter bank name',
                        validator: (v) => v == null || v.isEmpty
                            ? 'Bank name is required'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      _sheetLabel('Account Name *'),
                      const SizedBox(height: 8),
                      _sheetField(
                        controller: _accountNameController,
                        hint: 'Enter account name',
                        validator: (v) => v == null || v.isEmpty
                            ? 'Account name is required'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      _sheetLabel('Account Number *'),
                      const SizedBox(height: 8),
                      _sheetField(
                        controller: _accountNumberController,
                        hint: 'Enter account number',
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty
                            ? 'Account number is required'
                            : null,
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              // Cancel / Create buttons
              Padding(
                padding: EdgeInsets.fromLTRB(
                  20,
                  12,
                  20,
                  MediaQuery.of(context).viewInsets.bottom + 20,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          side: const BorderSide(color: Color(0xFFCCCCCC)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            color: Color(0xFF555555),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.createBtn,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Create',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sheetLabel(String text) => Text(
    text,
    style: const TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: Color(0xFF222222),
    ),
  );

  Widget _sheetField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(fontSize: 14, color: Color(0xFF333333)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
        const TextStyle(color: Color(0xFF999999), fontSize: 13),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
          const BorderSide(color: Color(0xFFDDDDDD), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
          const BorderSide(color: Color(0xFF5B9BD5), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
      ),
    );
  }
}


