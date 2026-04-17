// lib/features/auth/viewmodel/auth_viewmodel.dart

import 'package:flutter/foundation.dart';
import '../../../core/errors/app_exception.dart';
import '../../../data/models/user_model.dart';
import '../../../domain/repositories/auth_repository.dart';

enum AuthStatus { idle, loading, authenticated, unauthenticated, error }

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _repository;

  AuthViewModel(this._repository);

  // ── State ────────────────────────────────────────────────────────────────
  AuthStatus _status = AuthStatus.idle;
  UserModel? _user;
  String? _errorMessage;

  // ── Getters ──────────────────────────────────────────────────────────────
  AuthStatus get status => _status;
  UserModel? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == AuthStatus.loading;

  // ── Init: Check if user is already logged in ─────────────────────────────
  Future<void> init() async {
    _setStatus(AuthStatus.loading);
    _user = await _repository.getCurrentUser();
    _setStatus(
      _user != null ? AuthStatus.authenticated : AuthStatus.unauthenticated,
    );
  }

  // ── Sign Up ──────────────────────────────────────────────────────────────
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading();
    try {
      _user = await _repository.signUp(
        name: name,
        email: email,
        password: password,
      );
      _setStatus(AuthStatus.authenticated);
    } on AppException catch (e) {
      _setError(e.message);
    } catch (_) {
      _setError('Something went wrong. Please try again.');
    }
  }

  // ── Login ────────────────────────────────────────────────────────────────
  Future<void> login({
    required String email,
    required String password,
  }) async {
    _setLoading();
    try {
      _user = await _repository.login(email: email, password: password);
      _setStatus(AuthStatus.authenticated);
    } on AppException catch (e) {
      _setError(e.message);
    } catch (_) {
      _setError('Something went wrong. Please try again.');
    }
  }

  // ── Logout ───────────────────────────────────────────────────────────────
  Future<void> logout() async {
    _setLoading();
    try {
      await _repository.logout();
      _user = null;
      _setStatus(AuthStatus.unauthenticated);
    } on AppException catch (e) {
      _setError(e.message);
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // ── Private Helpers ──────────────────────────────────────────────────────
  void _setLoading() {
    _errorMessage = null;
    _setStatus(AuthStatus.loading);
  }

  void _setStatus(AuthStatus status) {
    _status = status;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    _setStatus(AuthStatus.error);
  }
}
