import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:pasteboard/pasteboard.dart';
import 'package:path_provider/path_provider.dart';

import 'image_download_service.dart';

/// 네트워크 이미지를 클립보드에 복사하는 서비스.
///
/// - iOS / Android / Web: [Pasteboard.writeImage] 사용
/// - Windows / macOS / Linux: writeImage 미지원 → 임시 PNG 파일 + writeFiles
class ClipboardService {
  ClipboardService({ImageDownloadService? imageDownloadService})
      : _imageDownloadService =
            imageDownloadService ?? ImageDownloadService();

  final ImageDownloadService _imageDownloadService;

  Future<void> copyImageFromUrl(String imageUrl) async {
    final bytes = await _imageDownloadService.downloadImageBytes(imageUrl);
    await copyImageBytes(bytes);
  }

  Future<void> copyImageBytes(Uint8List bytes) async {
    if (_supportsWriteImage) {
      await Pasteboard.writeImage(bytes);
      return;
    }

    final tempDir = await getTemporaryDirectory();
    final file = File(
      '${tempDir.path}/storylog_sticker_${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await file.writeAsBytes(bytes);
    await Pasteboard.writeFiles([file.path]);
  }

  bool get _supportsWriteImage {
    if (kIsWeb) return true;
    return Platform.isIOS || Platform.isAndroid;
  }
}
