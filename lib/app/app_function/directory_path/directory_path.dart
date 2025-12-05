import 'dart:io';

import 'package:path_provider/path_provider.dart';

class DirectoryPath {
  static Future getPath({required String fileName}) async {
    final Directory? tempDir = await getApplicationDocumentsDirectory();
    final filePath = Directory("${tempDir!.path}/$fileName");
    if (await filePath.exists()) {
      return filePath.path;
    } else {
      await filePath.create(recursive: true);
      return filePath.path;
    }
  }
}
