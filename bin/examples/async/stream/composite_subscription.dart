import 'dart:async';
import 'dart:io';

class _CompositeSubscription() {
  final _subscriptions = <StreamSubscription<Object?>>{};
  var _isDisposed = false;

  void add(StreamSubscription<Object?> subscription) {
    if (_isDisposed) {
      throw StateError('CompositeSubscription is already disposed.');
    }
    _subscriptions.add(subscription);
  }

  Future<void> dispose() async {
    if (_isDisposed) {
      return;
    }
    _isDisposed = true;
    final subscriptions = _subscriptions.toList();
    _subscriptions.clear();
    await Future.wait(
      subscriptions.map((subscription) => subscription.cancel()),
    );
  }
}

Future<void> main() async {
  final composite = _CompositeSubscription();
  final controller = StreamController<String>.broadcast();
  composite.add(controller.stream.listen(stdout.writeln));
  controller.add('🍎');
  await composite.dispose();
  await controller.close();
}
