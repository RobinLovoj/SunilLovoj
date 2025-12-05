import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import 'local_database.dart';
import 'dart:typed_data';

class VideoManager {
  static final VideoManager _instance = VideoManager._internal();
  factory VideoManager() => _instance;
  VideoManager._internal();

  final LocalDatabase _db = LocalDatabase();

   Future<String> saveVideoToLocalStorage(Uint8List videoBytes, {required String createdFor}) async {
    final dir = await getApplicationDocumentsDirectory();
    final fileName = const Uuid().v4();
    final videoPath = '${dir.path}/$fileName.mp4';

    final file = File(videoPath);
    await file.writeAsBytes(videoBytes);


    return videoPath;
  }

   Future<List<LocalVideo>> getSavedVideos() => _db.getAllVideos();

  Future<List<String>> getAllSavedVideoPaths() async {
    final videos = await _db.getAllVideos();
    return videos.map((v) => v.filePath).toList();
  }

   Future<String?> getLocalVideoPathMatchingUrl(String networkUrl) async {
    final allVideos = await _db.getAllVideos();

    final networkFileName = Uri.parse(networkUrl).pathSegments.last;

    for (final localVideo in allVideos) {
      final localFileName = File(localVideo.filePath).uri.pathSegments.last;
      if (localFileName == networkFileName) {
        return localVideo.filePath;
      }
    }
    return null;
  }
}
