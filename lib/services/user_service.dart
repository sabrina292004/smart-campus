import 'package:cloud_firestore/cloud_firestore.dart';

/// Owns the "users" collection. Document ID = Firebase Auth uid.
/// The document has EXACTLY 4 fields: name, email, photoUrl, createdAt.
class UserService {
  final CollectionReference<Map<String, dynamic>> _users =
      FirebaseFirestore.instance.collection('users');

  /// Called by Role 1 right after registration succeeds.
  Future<void> createUserDocument(String uid, String name, String email) {
    return _users.doc(uid).set({
      'name': name,
      'email': email,
      'photoUrl': '',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<Map<String, dynamic>?> getUser(String uid) async {
    final snap = await _users.doc(uid).get();
    return snap.data();
  }

  /// Only name and photoUrl are editable (email/createdAt stay untouched).
  Future<void> updateProfile(String uid,
      {required String name, required String photoUrl}) {
    return _users.doc(uid).update({'name': name, 'photoUrl': photoUrl});
  }
}
