import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Loginprovider extends ChangeNotifier {
  final TextEditingController passwordTextController = TextEditingController();
  final TextEditingController emailTextController = TextEditingController();
  final TextEditingController usernameTextController = TextEditingController();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  /// Returns null when sign-in succeeds, otherwise a user-friendly error.
  Future<String?> signinUser(String email, String password) async {
    _setLoading(true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (error) {
      return _authError(error);
    } catch (_) {
      return 'Something went wrong. Please try again.';
    } finally {
      _setLoading(false);
    }
  }

  /// Creates the Firebase account and stores the profile using the Auth UID.
  /// Returns null when registration succeeds, otherwise a user-friendly error.
  Future<String?> signupUser(String email, String password, String name) async {
    _setLoading(true);
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;
      if (user == null) {
        return 'Your account could not be created. Please try again.';
      }

      await user.updateDisplayName(name.trim());
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'email': email.trim(),
        'name': name.trim(),
        'userid': user.uid,
        'createdAt': FieldValue.serverTimestamp(),
      });

      return null;
    } on FirebaseAuthException catch (error) {
      return _authError(error);
    } on FirebaseException {
      return 'Your account was created, but your profile could not be saved. Please contact support.';
    } catch (_) {
      return 'Something went wrong. Please try again.';
    } finally {
      _setLoading(false);
    }
  }

  String _authError(FirebaseAuthException error) {
    switch (error.code) {
      case 'user-not-found':
      case 'invalid-credential':
        return 'The email or password is incorrect.';
      case 'wrong-password':
        return 'The password is incorrect.';
      case 'email-already-in-use':
        return 'An account already exists for this email.';
      case 'weak-password':
        return 'Choose a stronger password (at least 6 characters).';
      case 'invalid-email':
        return 'Enter a valid email address.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait and try again.';
      case 'network-request-failed':
        return 'Network error. Check your internet connection.';
      default:
        return error.message ?? 'Authentication failed. Please try again.';
    }
  }

  @override
  void dispose() {
    passwordTextController.dispose();
    emailTextController.dispose();
    usernameTextController.dispose();
    super.dispose();
  }
}
