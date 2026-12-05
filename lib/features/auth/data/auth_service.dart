import 'package:firebase_auth/firebase_auth.dart';
// Thin wrapper around Firebase Auth. Screens never talk to FirebaseAuth directly.

class AuthService {
  AuthService({FirebaseAuth? auth}) : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Name shown on Home. Uses the display name if set, otherwise the part of the email before @.
  String get displayName {
    final user = _auth.currentUser;
    if (user == null) return 'User';

    final name = user.displayName;
    if (name != null && name.trim().isNotEmpty) return name.trim();

    final email = user.email ?? '';
    return email.contains('@') ? email.split('@').first : 'User';
  }

  // Email of the signed-in user, shown on the Profile screen.
  String get email => _auth.currentUser?.email ?? '';
  String get uid => _auth.currentUser?.uid ?? '';

  Future<void> signIn({required String email, required String password}) {
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> signOut() => _auth.signOut();
}
