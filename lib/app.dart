import 'package:flutter/material.dart';

import 'screens/sticker_home_screen.dart';
import 'theme/app_theme.dart';

class StoryLogApp extends StatelessWidget {
  const StoryLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StoryLog Stickers',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const StickerHomeScreen(),
    );
  }
}
