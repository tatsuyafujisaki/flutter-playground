import 'dart:io';

final _whitespacePattern = RegExp(r'\s');

String _trimWhitespace(String s) => s.replaceAll(_whitespacePattern, '');

void main() {
  stdout.writeln(_trimWhitespace('🍎 🍏　🍊\n🍇')); // 🍎🍏🍊🍇
}
