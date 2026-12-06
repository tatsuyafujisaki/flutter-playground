import 'dart:io';

abstract final class _Fruit {
  static const apple = '🍎';
  static const orange = '🍊';
}

void main() {
  const apple = _Fruit.apple; // 🍎
  const orange = _Fruit.orange; // 🍊
  stdout
    ..writeln(apple)
    ..writeln(orange);
}
