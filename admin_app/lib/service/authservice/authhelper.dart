import 'package:firebase_auth/firebase_auth.dart';

class AuthHelper {
  static final auth = FirebaseAuth.instance;
  // SIgnup
  static Future<void> createaccount(String email, String password) async {
    try {
      await auth.createUserWithEmailAndPassword(
        email: email.toLowerCase().trim(),
        password: password.trim(),
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        throw "email already in use";
      }
      throw e.message ?? 'signup failed';
    }
  }

  //LOGIN
  static Future<String> loginaccount(String email, String password) async {
    try {
      await auth.signInWithEmailAndPassword(
        email: email.toLowerCase().trim(),
        password: password.trim(),
      );
      return "login successful";
    } on FirebaseAuthException catch (e) {
      if (e.code == 'invalid-credential') {
        return 'incorrect email or password';
      } else {
        return "Login failed. Try again";
      }
    } catch (e) {
      return e.toString();
    }
  }

  // LOGOUT
  static Future logout() async {
    try {
      await auth.signOut();
    } on FirebaseAuthException catch (e) {
      return e.message ?? "something went wrong";
    }
  }

  static String? get uid => auth.currentUser?.uid;
}
