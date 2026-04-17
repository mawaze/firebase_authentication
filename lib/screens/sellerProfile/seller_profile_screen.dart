import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../model/viewModel/seller_profile_viewmodel.dart';
import '../../widgets/section_card/section_card.dart';


// ── Constants ──────────────────────────────────────────────────────────────────
const _accent     = Color(0xFFE8654A);
const _bg         = Color(0xFFF3F4F6);
const _labelStyle = TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF1F2937));
const _hintStyle  = TextStyle(fontSize: 11, color: Color(0xFFADB5BD));
const _inputBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(6)),
  borderSide: BorderSide(color: Color(0xFFE5E7EB)),
);
const _focusedBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(6)),
  borderSide: BorderSide(color: _accent, width: 1.5),
);
const _disabledBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(6)),
  borderSide: BorderSide(color: Color(0xFFE5E7EB)),
);
const _baseDecoration = InputDecoration(
  border:        _inputBorder,
  enabledBorder: _inputBorder,
  focusedBorder: _focusedBorder,
  isDense: true,
  contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
);

// ── Entry Point ────────────────────────────────────────────────────────────────
class SellerProfilePage extends StatelessWidget {
  const SellerProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SellerProfileViewModel()
        ..initWithSignUpData(
          brandName:    'Jazzy',
          currentPlan:  'Trail',
          username:     'mawaze208',
          fullName:     'mawaze',
          email:        'mawaze@gmail.com',
        ),
      child: const _SellerProfileView(),
    );
  }
}

// ── View ───────────────────────────────────────────────────────────────────────
class _SellerProfileView extends StatelessWidget {
  const _SellerProfileView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: _buildAppBar(),
      body: const _ProfileBody(),
    );
  }

  PreferredSizeWidget _buildAppBar() => AppBar(
    backgroundColor: Colors.white,
    elevation: 1,
    shadowColor: const Color(0xFFE5E7EB),
    titleSpacing: 16,
    title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Profile Settings',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF111827))),
      Text('Manage your brand and account details',
          style: TextStyle(fontSize: 10, color: Colors.grey[500])),
    ]),
  );
}

// ── Body ───────────────────────────────────────────────────────────────────────
class _ProfileBody extends StatefulWidget {
  const _ProfileBody();

  @override
  State<_ProfileBody> createState() => _ProfileBodyState();
}

class _ProfileBodyState extends State<_ProfileBody> {
  // Controllers initialised once; values seeded in didChangeDependencies.
  late final TextEditingController _brandNameCtrl;
  late final TextEditingController _usernameCtrl;
  late final TextEditingController _fullNameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _addressCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _whatsappCtrl;
  late final TextEditingController _cnicCtrl;
  late final TextEditingController _currentPasswordCtrl;
  late final TextEditingController _newPasswordCtrl;
  late final TextEditingController _confirmPasswordCtrl;


  bool _seeded = false;

  @override
  void initState() {
    super.initState();
    _brandNameCtrl = TextEditingController();
    _usernameCtrl  = TextEditingController();
    _fullNameCtrl  = TextEditingController();
    _emailCtrl     = TextEditingController();
    _addressCtrl   = TextEditingController();
    _phoneCtrl     = TextEditingController();
    _whatsappCtrl  = TextEditingController();
    _cnicCtrl      = TextEditingController();
    _currentPasswordCtrl = TextEditingController();
    _newPasswordCtrl     = TextEditingController();
    _confirmPasswordCtrl = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_seeded) {
      final p = context.read<SellerProfileViewModel>().profile;
      if (p != null) {
        _brandNameCtrl.text = p.brandName;
        _usernameCtrl.text  = p.username;
        _fullNameCtrl.text  = p.fullName;
        _emailCtrl.text     = p.email;
        _addressCtrl.text   = p.address;
        _phoneCtrl.text     = p.phoneNumber;
        _whatsappCtrl.text  = p.whatsappNumber;
        _cnicCtrl.text      = p.cnic;
        _seeded = true;
      }
    }
  }

  @override
  void dispose() {
    _brandNameCtrl.dispose();
    _usernameCtrl.dispose();
    _fullNameCtrl.dispose();
    _emailCtrl.dispose();
    _addressCtrl.dispose();
    _phoneCtrl.dispose();
    _whatsappCtrl.dispose();
    _cnicCtrl.dispose();
    _currentPasswordCtrl.dispose();
    _newPasswordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  void _onFieldChanged() {
    context.read<SellerProfileViewModel>().updateField(
      brandName:      _brandNameCtrl.text,
      username:       _usernameCtrl.text,
      fullName:       _fullNameCtrl.text,
      email:          _emailCtrl.text,
      address:        _addressCtrl.text,
      phoneNumber:    _phoneCtrl.text,
      whatsappNumber: _whatsappCtrl.text,
      cnic:           _cnicCtrl.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = context.select<SellerProfileViewModel, dynamic>(
          (vm) => vm.profile,
    );

    if (profile == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Mandatory note
          _MandatoryNote(),
          const SizedBox(height: 14),

          // ── Brand Details ────────────────────────────────────────────────
          SectionCard(
            sectionTitle: 'Brand Details',
            children: [
              _label('Brand Name *'),
              const SizedBox(height: 4),
              _field(_brandNameCtrl, 'Enter brand name', onChanged: (_) => _onFieldChanged()),
              const SizedBox(height: 12),
              _label('Current Plan'),
              const SizedBox(height: 4),
              _readOnlyField(profile.currentPlan),
              const SizedBox(height: 12),
              _label('Brand Website Link'),
              const SizedBox(height: 4),
              _readOnlyField(profile.brandWebsiteLink),
              const SizedBox(height: 10),
              RichText(
                text: TextSpan(
                  style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
                  children: [
                    const TextSpan(text: 'To manage your Brand Settings and Store Theme, '),
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: () {
                          // TODO: navigate to brand settings
                        },
                        child: const Text(
                          'click here',
                          style: TextStyle(
                            fontSize: 11,
                            color: _accent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // ── Account Details ──────────────────────────────────────────────
          SectionCard(
            sectionTitle: 'Account Details',
            children: [
              Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _label('Username *'),
                  const SizedBox(height: 4),
                  _field(_usernameCtrl, 'Enter username', onChanged: (_) => _onFieldChanged()),
                ])),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _label('Fullname *'),
                  const SizedBox(height: 4),
                  _field(_fullNameCtrl, 'Enter full name', onChanged: (_) => _onFieldChanged()),
                ])),
              ]),
              const SizedBox(height: 12),
              _label('Email Address *'),
              const SizedBox(height: 4),
              _field(_emailCtrl, 'Enter email address',
                  type: TextInputType.emailAddress, onChanged: (_) => _onFieldChanged()),
            ],
          ),
          const SizedBox(height: 12),

          // ── Personal Details ─────────────────────────────────────────────
          SectionCard(
            sectionTitle: 'Personal Details',
            children: [
              _label('Address'),
              const SizedBox(height: 4),
              _field(_addressCtrl, 'Enter address', onChanged: (_) => _onFieldChanged()),

              const SizedBox(height: 12),

              _label('Phone Number'),
              const SizedBox(height: 4),
              _field(_phoneCtrl, 'Enter phone number',
                  type: TextInputType.phone, onChanged: (_) => _onFieldChanged()),

              const SizedBox(height: 12),

              _label('Whatsapp Number'),
              const SizedBox(height: 4),
              _field(_whatsappCtrl, 'Enter whatsapp number',
                  type: TextInputType.phone, onChanged: (_) => _onFieldChanged()),

              const SizedBox(height: 12),

              _label('CNIC *'),
              const SizedBox(height: 4),
              _field(_cnicCtrl, 'Enter your cnic number',
                  type: TextInputType.number, onChanged: (_) => _onFieldChanged()),
            ],
          ),
          const SizedBox(height: 16),
          SectionCard(
            sectionTitle: 'Change Password',
            children: [
              _label('Current Password *'),
              const SizedBox(height: 4),
              _field(_currentPasswordCtrl, 'Enter current password',
                  obscureText: true, onChanged: (_) => _onFieldChanged()),

              const SizedBox(height: 12),

              _label('New Password *'),
              const SizedBox(height: 4),
              _field(_newPasswordCtrl, 'Enter new password',
                  obscureText: true, onChanged: (_) => _onFieldChanged()),

              const SizedBox(height: 12),

              _label('Confirm New Password *'),
              const SizedBox(height: 4),
              _field(_confirmPasswordCtrl, 'Confirm new password',
                  obscureText: true, onChanged: (_) => _onFieldChanged()),
            ],
          ),
          // ── Feedback messages ────────────────────────────────────────────
          Consumer<SellerProfileViewModel>(
            builder: (_, vm, __) {
              if (vm.errorMessage != null) {
                return _FeedbackBanner(message: vm.errorMessage!, isError: true);
              }
              if (vm.successMessage != null) {
                return _FeedbackBanner(message: vm.successMessage!, isError: false);
              }
              return const SizedBox.shrink();
            },
          ),
          const SizedBox(height: 8),

          // ── Save Button ──────────────────────────────────────────────────
          Align(
            alignment: Alignment.centerRight,
            child: Consumer<SellerProfileViewModel>(
              builder: (ctx, vm, _) => ElevatedButton(
                onPressed: vm.isSaving ? null : () => vm.saveChanges(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _accent,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: _accent.withOpacity(0.6),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: vm.isSaving
                    ? const SizedBox(
                  width: 16, height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
                    : const Text('Save Changes',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // ── Field helpers ────────────────────────────────────────────────────────────
  Widget _label(String text) => Text(text, style: _labelStyle);

  Widget _field(
      TextEditingController ctrl,
      String hint, {
        TextInputType type = TextInputType.text,
        ValueChanged<String>? onChanged,
        bool obscureText = false,
      }) =>
      TextField(
        controller: ctrl,
        keyboardType: type,
        onChanged: onChanged,
        obscureText: obscureText,
        style: const TextStyle(fontSize: 11, color: Color(0xFF111827)),
        decoration: _baseDecoration.copyWith(hintText: hint, hintStyle: _hintStyle),
      );

  Widget _readOnlyField(String value) => TextField(
    readOnly: true,
    controller: TextEditingController(text: value),
    style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
    decoration: _baseDecoration.copyWith(
      filled: true,
      fillColor: const Color(0xFFF3F4F6),
      disabledBorder: _disabledBorder,
    ),
  );
}

// ── Shared small widgets ───────────────────────────────────────────────────────
class _MandatoryNote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF9C3),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: const Row(children: [
        Icon(Icons.info_outline, size: 12, color: Color(0xFF92400E)),
        SizedBox(width: 6),
        Text('All fields with * are mandatory',
            style: TextStyle(fontSize: 11, color: Color(0xFF92400E))),
      ]),
    );
  }
}

class _FeedbackBanner extends StatelessWidget {
  final String message;
  final bool   isError;
  const _FeedbackBanner({required this.message, required this.isError});

  @override
  Widget build(BuildContext context) {
    final color      = isError ? const Color(0xFFEF4444) : const Color(0xFF22C55E);
    final bgColor    = isError ? const Color(0xFFFEF2F2) : const Color(0xFFF0FDF4);
    final borderColor = isError ? const Color(0xFFFCA5A5) : const Color(0xFFBBF7D0);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: borderColor),
      ),
      child: Text(message, style: TextStyle(fontSize: 11, color: color)),
    );
  }
}