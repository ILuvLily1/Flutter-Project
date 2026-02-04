import 'package:flutter/material.dart';
import '../../../theme/text_styles.dart';

class TopStatsBar extends StatelessWidget {
  final int moves;
  final int timeSeconds;
  final Map<String, int?>? bestScore;
  
  const TopStatsBar({
    super.key,
    required this.moves,
    required this.timeSeconds,
    this.bestScore,
  });
  
  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(
            label: 'Moves',
            value: moves.toString(),
          ),
          _StatItem(
            label: 'Time',
            value: _formatTime(timeSeconds),
          ),
          if (bestScore != null && (bestScore!['moves'] != null || bestScore!['time'] != null))
            _StatItem(
              label: 'Best',
              value: bestScore!['moves'] != null
                  ? '${bestScore!['moves']} moves'
                  : _formatTime(bestScore!['time'] ?? 0),
            ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  
  const _StatItem({
    required this.label,
    required this.value,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: AppTextStyles.statsLabel,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.statsValue,
        ),
      ],
    );
  }
}
