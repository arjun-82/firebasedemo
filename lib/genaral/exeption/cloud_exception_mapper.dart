import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreCloudExceptionMapper {
  static String mapFirestoreException(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        return 'You do not have permission to perform this action.';
      case 'unavailable':
        return 'The Firestore service is temporarily unavailable. Please try again later.';
      case 'not-found':
        return 'The requested document was not found.';
      case 'already-exists':
        return 'A document with this ID already exists.';
      case 'invalid-argument':
        return 'Invalid data or parameters were provided.';
      case 'data-loss':
        return 'Critical data loss has occurred. Please contact support.';
      case 'cancelled':
        return 'The operation was cancelled.';
      case 'deadline-exceeded':
        return 'The request took too long to complete. Please try again.';
      case 'resource-exhausted':
        return 'The quota or resource limit has been reached.';
      case 'unauthenticated':
        return 'You must be signed in to perform this action.';
      case 'failed-precondition':
        return 'The system is in an invalid state for this request.';
      case 'aborted':
        return 'The operation was aborted. Please try again.';
      case 'out-of-range':
        return 'Operation was attempted past the valid range.';
      case 'unimplemented':
        return 'Operation is not implemented or not supported.';
      case 'internal':
        return 'An internal error occurred. Please try again later.';
      case 'unavailable-network':
        return 'Network connection is unavailable. Please check your internet connection.';
      case 'operation-suspended':
        return 'The operation has been suspended.';
      case 'unknown':
        return 'An unknown error occurred.';
      default:
        return e.message ?? 'An unknown Firestore error occurred.';
    }
  }
}
