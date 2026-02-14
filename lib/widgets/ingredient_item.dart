import 'package:flutter/material.dart';

class IngredientItem extends StatelessWidget {
  final String measure;
  final String ingredient;

  const IngredientItem({
    super.key,
    required this.measure,
    required this.ingredient,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: .start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: colorScheme.primary,
              shape: .circle,
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withAlpha(77),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                RichText(
                  text: TextSpan(
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                    children: [
                      TextSpan(
                        text: measure.isNotEmpty ? '$measure ' : '',
                        style: TextStyle(
                          fontWeight: .bold,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      TextSpan(text: ingredient),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Divider(
                  height: 1,
                  color: colorScheme.outlineVariant.withAlpha(128),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
