// lib/data/repositories/auth_repository_impl.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/errors/app_exception.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthRepositoryImpl({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  // ── Sign Up ──────────────────────────────────────────────────────────────
  @override
  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;

      final user = UserModel(uid: uid, name: name, email: email);

      // Store user details in Firestore
      await _firestore.collection('users').doc(uid).set(user.toJson());

      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapFirebaseError(e.code));
    } catch (_) {
      throw const AuthException('Sign up failed. Please try again.');
    }
  }

  // ── Login ────────────────────────────────────────────────────────────────
  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;
      return await _fetchUserFromFirestore(uid);
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapFirebaseError(e.code));
    } catch (_) {
      throw const AuthException('Login failed. Please try again.');
    }
  }

  // ── Logout ───────────────────────────────────────────────────────────────
  @override
  Future<void> logout() async {
    try {
      await _auth.signOut();
    } catch (_) {
      throw const AuthException('Logout failed. Please try again.');
    }
  }

  // ── Get Current User ─────────────────────────────────────────────────────
  @override
  Future<UserModel?> getCurrentUser() async {
    final firebaseUser = _auth.currentUser;
    if (firebaseUser == null) return null;

    try {
      return await _fetchUserFromFirestore(firebaseUser.uid);
    } catch (_) {
      return null;
    }
  }

  // ── Private Helpers ──────────────────────────────────────────────────────
  Future<UserModel> _fetchUserFromFirestore(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (!doc.exists || doc.data() == null) {
        throw const FirestoreException('User profile not found.');
      }
      return UserModel.fromJson(doc.data()!, uid);
    } on FirestoreException {
      rethrow;
    } catch (_) {
      throw const FirestoreException('Failed to load user data.');
    }
  }

  String _mapFirebaseError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Invalid email or password.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'No internet connection. Please check your network.';
      default:
        return 'Authentication failed. Please try again.';
    }
  }
}
