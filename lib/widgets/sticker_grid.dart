import 'package:flutter/material.dart';

import '../models/sticker.dart';
import 'sticker_tile.dart';

class StickerGrid extends StatelessWidget {
  const StickerGrid({
    super.key,
    required this.stickers,
    required this.onStickerTap,
    this.processingStickerId,
  });

  final List<Sticker> stickers;
  final ValueChanged<Sticker> onStickerTap;
  final String? processingStickerId;

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = _gridColumnCount(context);
    final textTheme = Theme.of(context).textTheme;

    if (stickers.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.auto_awesome_outlined,
              size: 36,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 12),
            Text(
              '이 카테고리에 스티커가 없어요',
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.88,
      ),
      itemCount: stickers.length,
      itemBuilder: (context, index) {
        final sticker = stickers[index];
        return StickerTile(
          sticker: sticker,
          isProcessing: processingStickerId == sticker.id,
          onTap: () => onStickerTap(sticker),
        );
      },
    );
  }

  int _gridColumnCount(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 900) return 4;
    if (width >= 600) return 3;
    return 2;
  }
}
