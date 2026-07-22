import 'package:firebase_auth/firebase_auth.dart';

import '../services/auth_service.dart';

class AuthRepository {
  AuthRepository._();

  static User? get currentUser => AuthService.currentUser;

  static Stream<User?> get authStateChanges => AuthService.authStateChanges;

  static Future<UserCredential> signUp({
    required String email,
    required String password,
  }) async {
    return await AuthService.signUp(email: email, password: password);
  }

  static Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    return await AuthService.signIn(email: email, password: password);
  }

  static Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required PhoneVerificationCompleted onCompleted,
    required PhoneVerificationFailed onFailed,
    required PhoneCodeSent onCodeSent,
    required PhoneCodeAutoRetrievalTimeout onTimeout,
  }) async {
    await AuthService.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      onCompleted: onCompleted,
      onFailed: onFailed,
      onCodeSent: onCodeSent,
      onTimeout: onTimeout,
    );
  }

  static Future<UserCredential> verifySmsCode({
    required String verificationId,
    required String smsCode,
  }) async {
    return await AuthService.verifySmsCode(
      verificationId: verificationId,
      smsCode: smsCode,
    );
  }

  static Future<void> updateDisplayName(String name) async {
    await AuthService.updateDisplayName(name);
  }

  static Future<void> sendPasswordResetEmail(String email) async {
    await AuthService.sendPasswordResetEmail(email);
  }

  static Future<void> signOut() async {
    await AuthService.signOut();
  }
}
