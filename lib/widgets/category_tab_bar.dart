import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class CategoryTabBar extends StatelessWidget {
  const CategoryTabBar({
    super.key,
    required this.selectedIndex,
    required this.onCategorySelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onCategorySelected;

  static const List<String> _labels = ['전체', '감성문구', 'Y2K', '손그림'];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _labels.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;

          return AnimatedScale(
            scale: isSelected ? 1.0 : 0.98,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => onCategorySelected(index),
                borderRadius: BorderRadius.circular(999),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: AppTheme.categoryChipDecoration(isSelected: isSelected),
                  child: Text(
                    _labels[index],
                    style: textTheme.labelLarge?.copyWith(
                      color: isSelected ? Colors.white : const Color(0xFF57534E),
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
