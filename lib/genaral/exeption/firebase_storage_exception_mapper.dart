import 'package:firebase_storage/firebase_storage.dart';

class FirebaseStorageExceptionMapper {
  static String mapStorageException(FirebaseException e) {
    switch (e.code) {
      case 'object-not-found':
        return 'The requested file was not found.';
      case 'unauthorized':
        return 'You don’t have permission to access this file.';
      case 'cancelled':
        return 'The file operation was cancelled.';
      case 'quota-exceeded':
        return 'Storage quota exceeded. Please delete unused files.';
      case 'invalid-checksum':
        return 'The file failed integrity check.';
      case 'retry-limit-exceeded':
        return 'Too many retry attempts. Please try again later.';
      case 'invalid-url':
        return 'The provided file URL is invalid.';
      default:
        return e.message ?? 'An unknown storage error occurred.';
    }
  }
}
