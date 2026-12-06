import 'dart:async';
import 'dart:io';

class _PeriodicRestartableTimer(
  final Duration duration,
  final void Function()? callback,
) {
  this {
    _timer = _createTimer();
  }

  void restart() {
    _timer.cancel();
    _timer = _createTimer();
  }

  void cancel() => _timer.cancel();

  Timer _createTimer() => .periodic(duration, (_) => callback?.call());

  late Timer _timer;
}

void main() {
  final timer = _PeriodicRestartableTimer(
    const Duration(seconds: 1),
    () => stdout.writeln(DateTime.now()),
  );

  Future<void>.delayed(const Duration(seconds: 3), timer.restart);

  Future<void>.delayed(const Duration(seconds: 6), timer.cancel);
}
