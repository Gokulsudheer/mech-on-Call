import 'package:firebase_auth/firebase_auth.dart';

import '../client/firebase_client.dart';

class AuthService {
  AuthService._();

  static User? get currentUser => FirebaseClient.currentUser;

  static Stream<User?> get authStateChanges => FirebaseClient.authStateChanges;

  static Future<UserCredential> signUp({
    required String email,
    required String password,
  }) async {
    return await FirebaseClient.auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  static Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    return await FirebaseClient.auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  static Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required PhoneVerificationCompleted onCompleted,
    required PhoneVerificationFailed onFailed,
    required PhoneCodeSent onCodeSent,
    required PhoneCodeAutoRetrievalTimeout onTimeout,
  }) async {
    await FirebaseClient.auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: onCompleted,
      verificationFailed: onFailed,
      codeSent: onCodeSent,
      codeAutoRetrievalTimeout: onTimeout,
    );
  }

  static Future<UserCredential> verifySmsCode({
    required String verificationId,
    required String smsCode,
  }) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );
    final user = currentUser;
    if (user != null) {
      return await user.linkWithCredential(credential);
    }
    return await FirebaseClient.auth.signInWithCredential(credential);
  }

  static Future<void> updateDisplayName(String name) async {
    await currentUser?.updateDisplayName(name);
  }

  static Future<void> sendPasswordResetEmail(String email) async {
    await FirebaseClient.auth.sendPasswordResetEmail(email: email);
  }

  static Future<void> signOut() async {
    await FirebaseClient.auth.signOut();
  }
}
