import 'package:firebase_core/firebase_core.dart';

/// Convenience formatting helpers on [Exception].
extension ExceptionExtension on Exception {
  /// A concise error description to show to the user.
  ///
  /// For a [FirebaseException], this omits the stack trace that its
  /// `toString()` includes.
  String get displayMessage => switch (this) {
    FirebaseException(:final code, :final message) => switch (message?.trim()) {
      final message? when message.isNotEmpty => '$code: $message',
      _ => code,
    },
    _ => '$this',
  };
}
