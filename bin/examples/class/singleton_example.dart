import 'dart:io';

/// https://stackoverflow.com/a/12649574/10867055
class _MySingleton._() {
  this {
    stdout.writeln('Perform some initialization.');
  }

  factory() => _singleton;

  static final _singleton = _MySingleton._();
  final DateTime initializedAt = .now();
}

void main() {
  stdout
    ..writeln(_MySingleton() == _MySingleton()) // true
    ..writeln(_MySingleton().initializedAt)
    ..writeln(_MySingleton().initializedAt); // Same timestamp as above.
}
