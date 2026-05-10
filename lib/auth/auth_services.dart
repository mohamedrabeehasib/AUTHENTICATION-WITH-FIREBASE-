import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  final _auth = FirebaseAuth.instance;

  // login
  Future<UserCredential> login(String email, String password) async {
    try {
      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      return throw _firebaseError(e.code);
    }
  }

  // register
  Future<UserCredential> register(String email, String password) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      return throw _firebaseError(e.code);
    }
  }

  // password reset => exercise for you

  // log out
  Future<void> logut() async {
    await _auth.signOut();
  }

  // fire base auth errors
  String _firebaseError(String error) {
    switch (error) {
      case 'user-not-found':
        return 'email not found';
      case 'wrong-password':
        return 'wrong password';
      case 'email-already-in-use':
        return 'email already use';
      case 'weak-password':
        return 'weak password';
      case 'invalid-email':
        return 'wrong email';
      default:
        return 'filed';
    }
  }
}
