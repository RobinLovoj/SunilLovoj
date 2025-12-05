import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_compress/video_compress.dart';

class AppThumbnailGenerator {
  Future<String?> generate(String path, {bool isNetwork = true, int quality = 50, int position = 1}) async {
    try {
      // Clean the path if it's a network URL
      String cleanPath = path;
      if (isNetwork) {
        cleanPath = _cleanUrl(path);
        if (cleanPath.isEmpty) {
          debugPrint("Error: Invalid URL format: $path");
          return null;
        }
      }

      final tempDir = await getTemporaryDirectory();
      late File videoFile;

      if (isNetwork) {
        final cachedFile = File('${tempDir.path}/${cleanPath.hashCode}.${cleanPath.split('.').last}');

        if (!await cachedFile.exists()) {
          await Dio().download(cleanPath, cachedFile.path,
              options: Options(receiveTimeout: Duration(seconds: 2), sendTimeout: Duration(seconds: 2)));
        }
        videoFile = cachedFile;
      } else {
        videoFile = File(cleanPath);
      }

      final thumbnailPath = await _generateThumbnail({
        'videoPath': videoFile.path,
        'position': position,
        'quality': quality,
      });

      return thumbnailPath;
    } catch (e) {
      debugPrint("Error generating thumbnail: $e");
      return null;
    }
  }

  /// Clean malformed URLs by removing invalid characters and ensuring proper format
  String _cleanUrl(String url) {
    try {
      // Remove any leading/trailing whitespace
      String cleanUrl = url.trim();
      
      // Remove multiple types of brackets - be more aggressive
      while (cleanUrl.startsWith('[') || cleanUrl.startsWith('[[')) {
        if (cleanUrl.startsWith('[[')) {
          cleanUrl = cleanUrl.substring(2);
        } else if (cleanUrl.startsWith('[')) {
          cleanUrl = cleanUrl.substring(1);
        }
      }
      
      while (cleanUrl.endsWith(']') || cleanUrl.endsWith(']]')) {
        if (cleanUrl.endsWith(']]')) {
          cleanUrl = cleanUrl.substring(0, cleanUrl.length - 2);
        } else if (cleanUrl.endsWith(']')) {
          cleanUrl = cleanUrl.substring(0, cleanUrl.length - 1);
        }
      }
      
      // Remove any trailing/leading quotes or spaces after bracket removal
      cleanUrl = cleanUrl.trim();
      
      // Validate that it's a proper URL
      if (cleanUrl.startsWith('http://') || cleanUrl.startsWith('https://')) {
        return cleanUrl;
      } else {
        debugPrint("Error: URL doesn't start with http:// or https://: $cleanUrl");
        return '';
      }
    } catch (e) {
      debugPrint("Error cleaning URL: $e");
      return '';
    }
  }
}

/// Helper function for generating thumbnail in a separate isolate
Future<String?> _generateThumbnail(Map<String, dynamic> params) async {
  final videoPath = params['videoPath'] as String;
  final position = params['position'] as int;
  final quality = params['quality'] as int;
  final thumbnailFile = await VideoCompress.getFileThumbnail(
    videoPath,
    position: position,
    quality: quality,
  );

  return thumbnailFile.path;
}
