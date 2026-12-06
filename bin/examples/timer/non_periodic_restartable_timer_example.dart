import 'dart:io';

import 'package:async/async.dart';

RestartableTimer _createAndStartNonPeriodicRestartableTimer([
  void Function()? callback,
]) => RestartableTimer(const Duration(seconds: 1), () => callback?.call());

void main() {
  final nonPeriodicRestartableTimer =
      _createAndStartNonPeriodicRestartableTimer(() {
        stdout
          ..writeln('The given duration has elapsed.')
          ..writeln(DateTime.now());
      });

  Future<void>.delayed(
    const Duration(seconds: 3),
    nonPeriodicRestartableTimer.reset,
  );
}
