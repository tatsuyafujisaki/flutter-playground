import 'package:flutter/widget_previews.dart';
import 'package:flutter_playground/ui/extension/async_snapshot_extension.dart';
import 'package:material_ui/material_ui.dart';

/// Previews a non-void [FutureBuilder] example.
@Preview(group: 'Async', name: 'Non-Void FutureBuilder')
Widget preview() => const _MyStatefulWidget();

class const _MyStatefulWidget() extends StatefulWidget {
  @override
  State<_MyStatefulWidget> createState() => _MyStatefulWidgetState();
}

class _MyStatefulWidgetState extends State<_MyStatefulWidget> {
  final _future = Future<String>.delayed(
    const Duration(seconds: 5),
    () => '🍎',
  );

  @override
  Widget build(BuildContext context) => FutureBuilder<String>(
    future: _future,
    builder: (context, snapshot) => snapshot.buildWidget(
      onData: (data) => Center(child: Text(data)),
      errorLogMessage: 'FutureBuilder error',
    ),
  );
}
