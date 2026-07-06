import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/sticker.dart';
import '../theme/app_theme.dart';

class StickerTile extends StatefulWidget {
  const StickerTile({
    super.key,
    required this.sticker,
    required this.onTap,
    this.isProcessing = false,
  });

  final Sticker sticker;
  final VoidCallback onTap;
  final bool isProcessing;

  @override
  State<StickerTile> createState() => _StickerTileState();
}

class _StickerTileState extends State<StickerTile> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTapDown: widget.isProcessing ? null : (_) => setState(() => _isPressed = true),
      onTapUp: widget.isProcessing ? null : (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.isProcessing ? null : widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOut,
        decoration: AppTheme.stickerCardDecoration(isPressed: _isPressed),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
                    child: CachedNetworkImage(
                      imageUrl: widget.sticker.imageUrl,
                      fit: BoxFit.contain,
                      placeholder: (_, __) => Center(
                        child: SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.5),
                          ),
                        ),
                      ),
                      errorWidget: (_, __, ___) => Icon(
                        Icons.image_not_supported_outlined,
                        color: Theme.of(context).colorScheme.outline,
                        size: 28,
                      ),
                    ),
                  ),
                  if (widget.isProcessing)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.18),
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                      ),
                      child: const Center(
                        child: SizedBox(
                          width: 26,
                          height: 26,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Text(
                widget.sticker.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: textTheme.labelSmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
