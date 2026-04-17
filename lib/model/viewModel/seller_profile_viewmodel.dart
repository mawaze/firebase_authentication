import 'package:flutter/material.dart';
import '../seller_profile_model.dart';

class SellerProfileViewModel extends ChangeNotifier {
  SellerProfileModel? _profile;
  bool   _isLoading    = false;
  bool   _isSaving     = false;
  String? _errorMessage;
  String? _successMessage;

  SellerProfileModel? get profile      => _profile;
  bool                get isLoading    => _isLoading;
  bool                get isSaving     => _isSaving;
  String?             get errorMessage => _errorMessage;
  String?             get successMessage => _successMessage;

  /// Call this after sign-up, passing in the data collected during onboarding.
  void initWithSignUpData({
    required String brandName,
    required String currentPlan,
    required String username,
    required String fullName,
    required String email,
  }) {
    _profile = SellerProfileModel(
      brandName:        brandName,
      currentPlan:      currentPlan,
      brandWebsiteLink: 'https://loomaze.com/brand/${brandName.toLowerCase().replaceAll(' ', '')}',
      username:         username,
      fullName:         fullName,
      email:            email,
      address:          '',
      phoneNumber:      '',
      whatsappNumber:   '',
      cnic:             '',
    );
    notifyListeners();
  }

  void updateField({
    String? brandName,
    String? username,
    String? fullName,
    String? email,
    String? address,
    String? phoneNumber,
    String? whatsappNumber,
    String? cnic,
  }) {
    if (_profile == null) return;
    _profile = _profile!.copyWith(
      brandName:      brandName,
      username:       username,
      fullName:       fullName,
      email:          email,
      address:        address,
      phoneNumber:    phoneNumber,
      whatsappNumber: whatsappNumber,
      cnic:           cnic,
    );
    // No notifyListeners here — controllers handle their own display state.
    // We only notify on save so the whole tree doesn't rebuild on every keystroke.
  }

  Future<void> saveChanges() async {
    if (_profile == null) return;
    if (!_validate()) return;

    _isSaving = true;
    _clearMessages();
    notifyListeners();

    try {
      // TODO: replace with repository call
      await Future.delayed(const Duration(seconds: 1));
      _successMessage = 'Profile saved successfully.';
    } catch (e) {
      _errorMessage = 'Failed to save. Please try again.';
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  bool _validate() {
    if (_profile!.brandName.trim().isEmpty) {
      _errorMessage = 'Brand name is required.';
      notifyListeners();
      return false;
    }
    if (_profile!.username.trim().isEmpty) {
      _errorMessage = 'Username is required.';
      notifyListeners();
      return false;
    }
    if (_profile!.email.trim().isEmpty) {
      _errorMessage = 'Email address is required.';
      notifyListeners();
      return false;
    }
    if (_profile!.cnic.trim().isEmpty) {
      _errorMessage = 'CNIC is required.';
      notifyListeners();
      return false;
    }
    return true;
  }

  void _clearMessages() {
    _errorMessage   = null;
    _successMessage = null;
  }
}