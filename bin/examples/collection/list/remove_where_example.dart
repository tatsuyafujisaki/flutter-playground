import 'dart:io';

class const _Fruit(final String emoji) {
  @override
  String toString() => 'Fruit(emoji: $emoji)';
}

void main() {
  final fruits = [const _Fruit('🍎'), const _Fruit('🍏'), const _Fruit('🍊')];

  stdout.writeln(fruits);
  fruits.removeWhere((fruit) => fruit.emoji == '🍏');
  stdout.writeln(fruits);
}
