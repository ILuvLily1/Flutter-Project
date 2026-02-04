import 'package:flutter/material.dart';
import '../../../theme/text_styles.dart';
import '../../../theme/colors.dart';

class BottomControls extends StatelessWidget {
  final VoidCallback onShuffle;
  final VoidCallback onReset;
  final VoidCallback onSettings;
  final int boardSize;
  
  const BottomControls({
    super.key,
    required this.onShuffle,
    required this.onReset,
    required this.onSettings,
    required this.boardSize,
  });
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ControlButton(
            icon: Icons.shuffle,
            label: 'Shuffle',
            onTap: onShuffle,
            isPrimary: true,
          ),
          _ControlButton(
            icon: Icons.refresh,
            label: 'Reset',
            onTap: onReset,
            isPrimary: false,
          ),
          _ControlButton(
            icon: Icons.settings,
            label: '${boardSize}x$boardSize',
            onTap: onSettings,
            isPrimary: false,
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;
  
  const _ControlButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isPrimary,
  });
  
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isPrimary ? AppColors.primaryButton : AppColors.secondaryButton,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: isPrimary ? AppColors.primaryButtonText : AppColors.secondaryButtonText,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTextStyles.buttonText.copyWith(
                color: isPrimary ? AppColors.primaryButtonText : AppColors.secondaryButtonText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
