import 'package:firebase_auth/firebase_auth.dart';

class HandleError {
  HandleError._();

  static String handleAuthError(FirebaseAuthException e) {
    switch (e.code) {
      // Email Errors
      case 'email-already-in-use':
        return 'This email is already registered';

      case 'invalid-email':
        return 'Please enter a valid email';

      case 'user-not-found':
        return 'No account found with this email';

      case 'wrong-password':
      case 'invalid-credential':
        return 'Email or password is incorrect';

      case 'weak-password':
        return 'Password is too weak';

      case 'requires-recent-login':
        return 'Please login again to continue';

      case 'too-many-requests':
        return 'Too many attempts. Try again later';

      // Account Errors
      case 'user-disabled':
        return 'This account has been disabled';

      case 'operation-not-allowed':
        return 'This operation is not allowed';

      case 'account-exists-with-different-credential':
        return 'An account already exists with a different sign-in method';

      // Network
      case 'network-request-failed':
        return 'Please check your internet connection';

      default:
        return 'Something went wrong. Please try again';
    }
  }
}
