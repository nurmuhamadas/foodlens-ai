import 'package:flutter/material.dart';

class ScoreBadge extends StatelessWidget {
  final double confidenceScore;

  const ScoreBadge({super.key, required this.confidenceScore});

  Color _getColor(double score) {
    return switch (score) {
      > 0.8 => Colors.green,
      > 0.5 => Colors.orangeAccent,
      _ => Colors.red,
    };
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _getColor(confidenceScore).withAlpha(50),
        borderRadius: .circular(20),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          Icon(Icons.auto_awesome, size: 14, color: _getColor(confidenceScore)),
          const SizedBox(width: 4),
          Text(
            '${(confidenceScore * 100).toStringAsFixed(0)}% Match',
            style: textTheme.labelMedium?.copyWith(
              color: _getColor(confidenceScore),
              fontWeight: .bold,
            ),
          ),
        ],
      ),
    );
  }
}
