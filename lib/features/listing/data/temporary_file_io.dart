import 'dart:io';

/// Removes a temporary file; one that is already gone is not an error.
Future<void> deleteTemporaryFile(String path) async {
  try {
    await File(path).delete();
  } on FileSystemException {
    // The system clears its temporary folder anyway.
  }
}
