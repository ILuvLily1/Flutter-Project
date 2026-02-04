import 'package:flutter/material.dart';
import '../../../theme/text_styles.dart';
import '../../../theme/colors.dart';

class SettingsSheet extends StatelessWidget {
  final int currentSize;
  final Function(int) onSizeChanged;

  const SettingsSheet({
    super.key,
    required this.currentSize,
    required this.onSizeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          const Text(
            'Board Size',
            style: AppTextStyles.h2,
          ),
          const SizedBox(height: 16),

          _SizeOption(
            size: 3,
            label: '3x3 (Easy)',
            isSelected: currentSize == 3,
            onTap: () {
              onSizeChanged(3);
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 12),
          _SizeOption(
            size: 4,
            label: '4x4 (Medium)',
            isSelected: currentSize == 4,
            onTap: () {
              onSizeChanged(4);
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 12),
          _SizeOption(
            size: 5,
            label: '5x5 (Hard)',
            isSelected: currentSize == 5,
            onTap: () {
              onSizeChanged(5);
              Navigator.pop(context);
            },
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _SizeOption extends StatelessWidget {
  final int size;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SizeOption({
    required this.size,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryButton.withValues(alpha: 0.1)
              : Colors.transparent,
          border: Border.all(
            color: isSelected ? AppColors.primaryButton : Colors.grey[300]!,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color:
                      isSelected ? AppColors.primaryButton : Colors.grey[400]!,
                  width: 2,
                ),
                color:
                    isSelected ? AppColors.primaryButton : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: AppTextStyles.bodyLarge.copyWith(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color:
                    isSelected ? AppColors.primaryButton : AppColors.statsText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
