import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth/error_codes.dart' as auth_error;
import 'package:easy_localization/easy_localization.dart';

class AuthService {
  final LocalAuthentication _auth = LocalAuthentication();

  Future<bool> canCheckBiometrics() async {
    try {
      final bool canAuthenticateWithBiometrics = await _auth.canCheckBiometrics;
      final bool canAuthenticate =
          canAuthenticateWithBiometrics || await _auth.isDeviceSupported();
      return canAuthenticate;
    } on PlatformException catch (_) {
      return false;
    }
  }

  Future<(bool isSuccess, String? errorMessage)> authenticate() async {
    final bool canCheck = await canCheckBiometrics();
    if (!canCheck) {
      return (false, 'auth.error_not_available'.tr());
    }

    try {
      final bool didAuthenticate = await _auth.authenticate(
        localizedReason: 'auth.biometric_reason'.tr(),
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: false, // fallback to pin
        ),
      );

      return (
        didAuthenticate,
        didAuthenticate ? null : 'auth.error_failed'.tr(),
      );
    } on PlatformException catch (e) {
      if (e.code == auth_error.notEnrolled) {
        return (false, 'auth.error_not_available'.tr());
      } else if (e.code == auth_error.lockedOut ||
          e.code == auth_error.permanentlyLockedOut) {
        return (false, 'auth.error_failed'.tr());
      } else {
        return (false, 'auth.error_canceled'.tr());
      }
    }
  }

  /// Hash a 4-digit PIN using SHA-256.
  String hashPin(String pin) {
    final bytes = utf8.encode(pin);
    return sha256.convert(bytes).toString();
  }

  /// Verify an input PIN against a stored hash.
  bool verifyPin(String input, String storedHash) {
    return hashPin(input) == storedHash;
  }
}
