import 'dart:typed_data';

import 'package:gal/gal.dart';

import 'image_download_service.dart';

class GalleryService {
  GalleryService({ImageDownloadService? imageDownloadService})
      : _imageDownloadService =
            imageDownloadService ?? ImageDownloadService();

  final ImageDownloadService _imageDownloadService;

  Future<void> saveImageFromUrl(String imageUrl, {required String name}) async {
    final bytes = await _imageDownloadService.downloadImageBytes(imageUrl);
    await saveImageBytes(bytes, name: name);
  }

  Future<void> saveImageBytes(Uint8List bytes, {required String name}) async {
    if (!await Gal.hasAccess()) {
      final granted = await Gal.requestAccess();
      if (!granted) {
        throw Exception('사진 앨범 접근 권한이 필요합니다');
      }
    }

    await Gal.putImageBytes(bytes, name: '$name.png');
  }
}
