import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static User? get currentUser => _auth.currentUser;

  // 1. Sign Up User or Admin
  static Future<UserCredential> signUp({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    String role = 'user',
  }) async {
    UserCredential cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );

    if (cred.user != null) {
      await _db.collection('users').doc(cred.user!.uid).set({
        'uid': cred.user!.uid,
        'fullName': fullName,
        'email': email.trim(),
        'phone': phone.trim(),
        'role': role,
        'status': 'Active',
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    return cred;
  }

  // 2. Login User or Admin
  static Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );
  }

  // 3. Fetch User Role ('user' or 'admin')
  static Future<String> getUserRole(String uid) async {
    try {
      DocumentSnapshot doc = await _db.collection('users').doc(uid).get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data() as Map<String, dynamic>;
        return data['role'] ?? 'user';
      }
    } catch (_) {}
    return 'user';
  }

  // 4. Send Password Reset Email via Firebase Auth
  static Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  // 5. Sign Out
  static Future<void> logout() async {
    await _auth.signOut();
  }
}
