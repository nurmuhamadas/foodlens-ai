import 'dart:io';

import 'package:flutter/material.dart';
import 'package:foodlens_ai/widgets/score_badge.dart';

class ResultPreviewCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final double confidenceScore;

  const ResultPreviewCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.confidenceScore,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: .infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: .circular(48),
        border: .all(color: Colors.grey.withAlpha(50), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(38),
            spreadRadius: 5,
            blurRadius: 20,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: .circle,
              border: .all(color: colorScheme.primary, width: 2),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withAlpha(50),
                  spreadRadius: 2,
                  blurRadius: 4,
                ),
              ],
            ),
            child: ClipOval(
              child: Image.file(
                File(imagePath),
                fit: .cover,
                errorBuilder: (_, _, _) {
                  return Container(
                    color: Colors.grey[200],
                    child: const Icon(
                      Icons.image_not_supported,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'IDENTIFIED DISH',
                  style: textTheme.labelSmall?.copyWith(
                    color: Colors.grey[500],
                    fontWeight: .w500,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 4),

                Text(
                  name,
                  style: textTheme.headlineSmall?.copyWith(fontWeight: .w800),
                  maxLines: 2,
                  overflow: .ellipsis,
                ),
                const SizedBox(height: 8),

                ScoreBadge(confidenceScore: confidenceScore),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
