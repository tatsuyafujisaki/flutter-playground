import 'dart:io';

import 'package:flutter_playground/data/enum/fruit.dart';

void main() {
  stdout
    ..writeln(Fruit.values.elementAtOrNull(0)) // Fruit.unknown
    ..writeln(Fruit.values.elementAtOrNull(1)) // Fruit.apple
    ..writeln(Fruit.values.elementAtOrNull(2)) // Fruit.orange
    ..writeln(Fruit.values.elementAtOrNull(3)) // null
    // stdout.writeln(Fruit.values.elementAtOrNull(null)); // Compilation error
    ..writeln(switch (Fruit.of('🍎')) {
      .unknown => 'Unknown fruit!',
      .apple => 'Apple!',
      .orange => 'Orange!',
    });
}
