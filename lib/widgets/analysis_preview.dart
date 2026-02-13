import 'package:flutter/material.dart';

class AnalysisPreview extends StatelessWidget {
  final String name;
  final double confidencesScore;

  const AnalysisPreview({
    super.key,
    required this.name,
    required this.confidencesScore,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: 300,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: .circular(24),
      ),
      child: Row(
        children: [
          Container(
            padding: .all(8),
            decoration: BoxDecoration(
              shape: .circle,
              color: colorScheme.primaryContainer,
            ),
            child: Icon(
              Icons.restaurant,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  name,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: .w700,
                    color: colorScheme.primary,
                    overflow: .ellipsis,
                  ),
                ),
                Text(
                  '${(confidencesScore * 100).toStringAsFixed(2)}% confidence',
                  style: textTheme.bodyMedium?.copyWith(
                    overflow: .ellipsis,
                    color: switch (confidencesScore) {
                      > 0.8 => Colors.green,
                      > 0.5 => Colors.yellow,
                      _ => Colors.red,
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
