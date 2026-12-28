import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  AuthService({FirebaseAuth? auth, FirebaseFirestore? firestore})
      : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  Future<void> signUp({required String name, required String email, required String password}) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = credential.user;
    if (user == null) throw Exception('Account creation failed. Please try again.');
    await user.updateDisplayName(name.trim());
    await _firestore.collection('users').doc(user.uid).set({
      'name': name.trim(),
      'email': email.trim(),
      'uid': user.uid,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> signIn({required String email, required String password}) =>
      _auth.signInWithEmailAndPassword(email: email.trim(), password: password);

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email.trim());

  Future<void> signOut() => _auth.signOut();

  /// Creates a UID-keyed profile when an authenticated legacy account has none.
  Future<Map<String, dynamic>> getOrCreateProfile(User user) async {
    final ref = _firestore.collection('users').doc(user.uid);
    final snapshot = await ref.get();
    final existing = snapshot.data() ?? <String, dynamic>{};
    final authName = user.displayName?.trim().isNotEmpty == true
        ? user.displayName!.trim()
        : (user.email?.split('@').first ?? 'User');
    final name = (existing['name'] as String?)?.trim().isNotEmpty == true
        ? existing['name'] as String
        : authName;
    final email = (existing['email'] as String?)?.trim().isNotEmpty == true
        ? existing['email'] as String
        : (user.email ?? '');

    final profile = <String, dynamic>{
      'uid': user.uid,
      'name': name,
      'email': email,
      if (existing['createdAt'] != null)
        'createdAt': existing['createdAt']
      else
        'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
    await ref.set(profile, SetOptions(merge: true));
    final saved = await ref.get();
    return saved.data() ?? {
      'uid': user.uid,
      'name': name,
      'email': email,
    };
  }

  Future<void> updateProfileName({required User user, required String name}) async {
    final cleanName = name.trim();
    if (cleanName.isEmpty) throw ArgumentError('Name cannot be empty.');
    await user.updateDisplayName(cleanName);
    await _firestore.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'name': cleanName,
      'email': user.email ?? '',
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    await user.reload();
  }
}
