import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter_playground/data/utils/directories.dart';

/// Writes [bytes] to [filename] in external storage and returns the path.
Future<String?> saveBinaryFileToExternalStorageDirectory(
  List<int> bytes, [
  String filename = 'deleteme',
]) => _save(filename, (file) => file.writeAsBytes(bytes, mode: .writeOnly));

/// Writes [contents] to [filename] in external storage and returns the path.
Future<String?> saveTextFileToExternalStorageDirectory(
  String contents, [
  String filename = 'deleteme.txt',
]) => _save(filename, (file) => file.writeAsString(contents, mode: .writeOnly));

/// Logs an `adb pull` command to retrieve the file saved at [path].
void showHowToPullSavedFile(String path) =>
    developer.log('👉 adb pull $path ~/Desktop');

/// Writes [filename] in external storage with [write] and returns a path
/// that the device file explorer shows, or `null` if external storage is
/// unavailable.
Future<String?> _save(
  String filename,
  Future<File> Function(File file) write,
) async {
  final path = await joinExternalStorageDirectory(filename);
  if (path == null) {
    return null;
  }
  await write(File(path));
  return _getDeviceFileExplorerFriendlyExternalStorageDirectory(path);
}

String _getDeviceFileExplorerFriendlyExternalStorageDirectory(
  String externalStorageDirectoryPath,
) => externalStorageDirectoryPath
    .replaceFirst('/data/user/0', '/data/data')
    .replaceFirst('/storage/emulated/0', '/sdcard');
