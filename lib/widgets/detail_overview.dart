import 'package:flutter/material.dart';
import 'package:foodlens_ai/data/models/recipe_model.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailOverview extends StatelessWidget {
  final RecipeModel recipe;

  const DetailOverview({super.key, required this.recipe});

  Future<void> _launchYoutube() async {
    if (recipe.strYoutube == null || recipe.strYoutube!.isEmpty) {
      return;
    }

    final uri = Uri.parse(recipe.strYoutube!);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final tags = recipe.tagsList;

    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          crossAxisAlignment: .start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    recipe.strMeal,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: .bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.restaurant,
                        size: 16,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        recipe.formattedCategory,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          color: colorScheme.outline,
                          shape: .circle,
                        ),
                      ),
                      Icon(Icons.place, size: 16, color: colorScheme.primary),
                      const SizedBox(width: 4),
                      Text(
                        recipe.formattedArea,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: .circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.star, size: 14, color: colorScheme.primary),
                  const SizedBox(width: 4),
                  const Text(
                    '4.8',
                    style: TextStyle(fontSize: 18, fontWeight: .bold),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        SingleChildScrollView(
          scrollDirection: .horizontal,
          child: Row(
            children: [
              if (tags.isEmpty) ...[
                _buildChip(context, label: 'Delicious', isPrimary: true),
                const SizedBox(width: 8),
                _buildChip(context, label: 'Easy Prep'),
                const SizedBox(width: 8),
                _buildChip(context, label: 'Homemade'),
              ],
              if (tags.isNotEmpty)
                ...tags.map(
                  (tag) => _buildChip(
                    context,
                    label: tag,
                    isPrimary: tag == tags.first,
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        if (recipe.strYoutube != null && recipe.strYoutube!.isNotEmpty)
          ElevatedButton(
            onPressed: _launchYoutube,
            style: ElevatedButton.styleFrom(
              backgroundColor: colorScheme.onSurface,
              foregroundColor: colorScheme.surface,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: .circular(50)),
              elevation: 4,
            ),
            child: Row(
              mainAxisAlignment: .center,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: .circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Watch Video Tutorial',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

        if (recipe.strYoutube != null && recipe.strYoutube!.isNotEmpty)
          const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildChip(
    BuildContext context, {
    required String label,
    bool isPrimary = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isPrimary
            ? colorScheme.primaryContainer
            : colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
        border: isPrimary
            ? null
            : Border.all(color: colorScheme.outlineVariant.withAlpha(128)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isPrimary
                  ? colorScheme.onPrimaryContainer
                  : colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
