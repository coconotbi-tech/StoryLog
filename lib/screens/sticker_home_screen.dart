import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../data/dummy_stickers.dart';
import '../models/sticker.dart';
import '../models/sticker_category.dart';
import '../services/clipboard_service.dart';
import '../services/gallery_service.dart';
import '../theme/app_theme.dart';
import '../widgets/category_tab_bar.dart';
import '../widgets/sticker_action_sheet.dart';
import '../widgets/sticker_grid.dart';

class StickerHomeScreen extends StatefulWidget {
  const StickerHomeScreen({super.key});

  @override
  State<StickerHomeScreen> createState() => _StickerHomeScreenState();
}

class _StickerHomeScreenState extends State<StickerHomeScreen> {
  final ClipboardService _clipboardService = ClipboardService();
  final GalleryService _galleryService = GalleryService();

  int _selectedCategoryIndex = 0;
  String? _processingStickerId;

  List<Sticker> get _filteredStickers {
    if (_selectedCategoryIndex == 0) return dummyStickers;

    final category = StickerCategory.values[_selectedCategoryIndex - 1];
    return dummyStickers
        .where((sticker) => sticker.category == category)
        .toList();
  }

  Future<void> _onStickerTap(Sticker sticker) async {
    if (_processingStickerId != null) return;

    final action = await StickerActionSheet.show(
      context: context,
      sticker: sticker,
    );

    if (!mounted || action == null) return;
    await _handleStickerAction(sticker, action);
  }

  Future<void> _handleStickerAction(
    Sticker sticker,
    StickerAction action,
  ) async {
    if (_processingStickerId != null) return;

    setState(() => _processingStickerId = sticker.id);

    try {
      switch (action) {
        case StickerAction.saveToGallery:
          await _galleryService.saveImageFromUrl(
            sticker.imageUrl,
            name: sticker.id,
          );
          if (!mounted) return;
          _showSnackBar(
            message: AppConstants.saveSuccessMessage,
            icon: Icons.photo_library_outlined,
          );
        case StickerAction.copyToClipboard:
          await _clipboardService.copyImageFromUrl(sticker.imageUrl);
          if (!mounted) return;
          _showSnackBar(
            message: AppConstants.copySuccessMessage,
            icon: Icons.check_circle_outline,
          );
      }
    } catch (_) {
      if (!mounted) return;

      final message = action == StickerAction.saveToGallery
          ? AppConstants.saveErrorMessage
          : AppConstants.copyErrorMessage;

      _showSnackBar(
        message: message,
        icon: Icons.error_outline,
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() => _processingStickerId = null);
      }
    }
  }

  void _showSnackBar({
    required String message,
    required IconData icon,
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(message)),
            ],
          ),
          margin: const EdgeInsets.all(20),
          duration: const Duration(seconds: 3),
          backgroundColor: isError
              ? Theme.of(context).colorScheme.error
              : null,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppConstants.appTitle, style: textTheme.headlineSmall),
                  const SizedBox(height: 6),
                  Text(
                    AppConstants.appSubtitle,
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.accentSoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.touch_app_rounded,
                    size: 18,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      AppConstants.usageHint,
                      style: textTheme.labelLarge?.copyWith(
                        color: const Color(0xFF9D4A66),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            CategoryTabBar(
              selectedIndex: _selectedCategoryIndex,
              onCategorySelected: (index) {
                setState(() => _selectedCategoryIndex = index);
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: StickerGrid(
                stickers: _filteredStickers,
                processingStickerId: _processingStickerId,
                onStickerTap: _onStickerTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
