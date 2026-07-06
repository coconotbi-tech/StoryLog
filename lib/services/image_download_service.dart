import 'dart:typed_data';

import 'package:http/http.dart' as http;

class ImageDownloadService {
  Future<Uint8List> downloadImageBytes(String imageUrl) async {
    final response = await http.get(Uri.parse(imageUrl));

    if (response.statusCode != 200) {
      throw Exception('이미지 다운로드 실패 (${response.statusCode})');
    }

    return response.bodyBytes;
  }
}
