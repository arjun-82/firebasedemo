import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthExceptionMapper {
  static String mapFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'The email address is badly formatted.';
      case 'user-disabled':
        return 'This user has been disabled.';
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'email-already-in-use':
        return 'This email is already in use.';
      case 'weak-password':
        return 'The password is too weak.';
      case 'operation-not-allowed':
        return 'Operation not allowed. Please enable it in Firebase.';
      case 'invalid-credential':
        return 'The supplied auth credential is malformed or has expired.';
      case 'credential-already-in-use':
      case 'account-exists-with-different-credential':
        return 'This credential is already linked with a different account.';
      case 'invalid-verification-code':
        return 'The verification code is invalid.';
      case 'invalid-verification-id':
        return 'The verification ID is invalid.';
      case 'invalid-action-code':
      case 'expired-action-code':
        return 'The action code is invalid or has expired.';
      case 'too-many-requests':
        return 'Too many requests. Try again later.';
      case 'requires-recent-login':
        return 'This operation is sensitive and requires recent authentication. Please sign in again and try again.';
      case 'network-request-failed':
        return 'A network error (such as timeout, interrupted connection or unreachable host) has occurred.';
      case 'user-token-expired':
      case 'invalid-user-token':
        return 'The user\'s credential is no longer valid. The user must sign in again.';
      case 'popup-closed-by-user':
        return 'The popup has been closed by the user before finalizing the operation.';
      case 'cancelled-popup-request':
        return 'Cancelled popup request. Only one popup request is allowed at a time.';
      case 'web-storage-unsupported':
        return 'Web storage is not supported in this browser.';
      case 'missing-email':
        return 'The email is missing from the request.';
      case 'provider-already-linked':
        return 'This provider is already linked to the user\'s account.';
      case 'no-such-provider':
      case 'invalid-provider-id':
        return 'The specified authentication provider is not supported.';
      case 'invalid-custom-token':
        return 'The custom token format is incorrect or the token is invalid.';
      case 'custom-token-mismatch':
        return 'The custom token corresponds to a different audience.';
      case 'quota-exceeded':
        return 'Quota for the operation has been exceeded. Try again later.';
      default:
        return e.message ?? 'An unknown error occurred.';
    }
  }
}
