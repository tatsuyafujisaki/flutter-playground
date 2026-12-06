import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Downloads binary data from [uri] with [dio] and returns the response bytes.
Future<Uint8List> downloadBinaryFile(Dio dio, Uri uri) async {
  final bytes = await _download<List<int>>(dio, uri, responseType: .bytes);
  return Uint8List.fromList(bytes);
}

/// Downloads text content from [uri] with [dio] and returns the response body.
Future<String> downloadTextFile(Dio dio, Uri uri) =>
    _download<String>(dio, uri, responseType: .plain);

Future<T> _download<T>(
  Dio dio,
  Uri uri, {
  required ResponseType responseType,
}) async {
  final response = await dio.getUri<T>(
    uri,
    options: Options(responseType: responseType),
  );
  if (response.data case final data?) {
    return data;
  }
  throw Exception(
    'Status code: ${response.statusCode}\n'
    'Status message: ${response.statusMessage}\n'
    'URL: $uri',
  );
}
