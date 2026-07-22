import 'package:cloud_firestore/cloud_firestore.dart';

import '../client/firebase_client.dart';
import '../models/user_model.dart';

class UserService {
  UserService._();

  static FirebaseFirestore get _firestore => FirebaseFirestore.instance;

  static CollectionReference get _usersCollection =>
      _firestore.collection('users');

  static Future<void> saveUser(UserModel user) async {
    final firebaseUser = FirebaseClient.currentUser;
    if (firebaseUser == null) return;

    await _usersCollection.doc(firebaseUser.uid).set({
      'name': user.name,
      'email': user.email,
      'phone': user.phone,
      'gender': user.gender,
      'dateOfBirth': user.dateOfBirth,
      'memberSince': user.memberSince,
      'hasProfilePicture': user.hasProfilePicture,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  static Future<UserModel?> getUser() async {
    final firebaseUser = FirebaseClient.currentUser;
    if (firebaseUser == null) return null;

    final doc = await _usersCollection.doc(firebaseUser.uid).get();
    if (!doc.exists) return null;

    final data = doc.data() as Map<String, dynamic>?;
    if (data == null) return null;

    return UserModel(
      name: data['name'] as String? ?? '',
      email: data['email'] as String? ?? '',
      phone: data['phone'] as String? ?? '',
      gender: data['gender'] as String? ?? 'Not specified',
      dateOfBirth: data['dateOfBirth'] as String? ?? '',
      memberSince: data['memberSince'] as String? ?? 'Jan 2024',
      hasProfilePicture: data['hasProfilePicture'] as bool? ?? false,
    );
  }
}
