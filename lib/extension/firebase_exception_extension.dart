import 'package:firebase_core/firebase_core.dart';

/// Convenience formatting helpers on [FirebaseException].
extension FirebaseExceptionExtension on FirebaseException {
  /// A concise error description without the stack trace included by
  /// [toString].
  String get displayMessage => switch (message?.trim()) {
    final message? when message.isNotEmpty => '$code: $message',
    _ => code,
  };
}
