import 'sticker_category.dart';

class Sticker {
  const Sticker({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.category,
  });

  final String id;
  final String name;
  final String imageUrl;
  final StickerCategory category;
}
