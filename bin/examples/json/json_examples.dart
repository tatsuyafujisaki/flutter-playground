import 'dart:convert';
import 'dart:io';

import '../freezed/person.dart';

Map<String, dynamic> _jsonDecodeToMap(String json) {
  try {
    if (jsonDecode(json) case final Map<String, dynamic> map) {
      return map;
    }
    stderr.writeln('Decoded JSON is not an object: $json');
  } on FormatException catch (error, stackTrace) {
    stderr
      ..writeln('Failed to decode JSON to map: $error')
      ..writeln(stackTrace);
  }
  return <String, dynamic>{};
}

String _minifyJson(String json) => jsonEncode(jsonDecode(json));

T _parseObject<T>(
  String json,
  T Function(Map<String, dynamic> json) toElement,
) => switch (jsonDecode(json)) {
  final Map<String, dynamic> map => toElement(map),
  final decoded => throw FormatException('Expected JSON object: $decoded'),
};

List<T> _parseArray<T>(
  String json,
  T Function(Map<String, dynamic> json) toElement,
) => switch (jsonDecode(json)) {
  final List<dynamic> list => [
    for (final item in list)
      switch (item) {
        final Map<String, dynamic> map => toElement(map),
        _ => throw FormatException('Expected JSON object element: $item'),
      },
  ],
  final decoded => throw FormatException('Expected JSON array: $decoded'),
};

void _logJsonRootType(String json) {
  stdout.writeln(jsonDecode(json).runtimeType);
}

void main() {
  stdout
    ..writeln(_jsonDecodeToMap('{"a": 1}'))
    ..writeln(_minifyJson('{"a": 1, "b": 2}'))
    ..writeln(_parseObject('{ "name": "John", "age": 42 }', Person.fromJson))
    ..writeln(
      _parseArray(
        '[{ "name": "John", "age": 42 }, { "name": "Jane", "age": 18 }]',
        Person.fromJson,
      ),
    );

  _logJsonRootType('{ "name": "Jane", "age": 18 }'); // _Map<String, dynamic>

  _logJsonRootType('["a", "b"]'); // List<dynamic>

  _logJsonRootType('-1'); // int
  _logJsonRootType('3.14'); // double

  _logJsonRootType('"abc"'); // String

  _logJsonRootType('true'); // bool
  _logJsonRootType('false'); // bool

  _logJsonRootType('null'); // Null
}
