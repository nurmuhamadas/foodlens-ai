import 'package:flutter/material.dart';
import 'package:foodlens_ai/data/models/recipe_model.dart';
import 'package:foodlens_ai/ui/recipe_detail_screen.dart';

class RecipeCard extends StatelessWidget {
  final RecipeModel recipe;

  const RecipeCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RecipeDetailScreen(recipe: recipe),
          ),
        );
      },
      child: Container(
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
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: .start,
            children: [
              ClipRRect(
                borderRadius: .circular(32),
                child: SizedBox(
                  width: 96,
                  height: 96,
                  child: Hero(
                    tag: recipe.formattedImageUrl,
                    child: Image.network(
                      recipe.formattedImageUrl,
                      fit: .cover,
                      loadingBuilder: (_, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: Colors.grey[200],
                          child: const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      },
                      errorBuilder: (_, _, _) {
                        return Container(
                          color: Colors.grey[200],
                          child: Icon(
                            Icons.restaurant,
                            color: Colors.grey[400],
                            size: 32,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      recipe.strMeal,
                      style: textTheme.titleLarge?.copyWith(fontWeight: .w700),
                      maxLines: 2,
                      overflow: .ellipsis,
                    ),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Icon(
                          Icons.restaurant_outlined,
                          size: 14,
                          color: Colors.grey[500],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          recipe.formattedCategory,
                          style: textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey[400],
                            shape: .circle,
                          ),
                        ),
                        Text(
                          recipe.formattedArea,
                          style: textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    if (recipe.tagsList.isNotEmpty)
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: recipe.tagsList.map((tag) {
                          return _buildTag(tag);
                        }).toList(),
                      ),

                    if (recipe.tagsList.isEmpty)
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          _buildTag('Special'),
                          _buildTag('Easy Prep'),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTag(String tag) {
    final colors = [
      (Colors.orange[50]!, Colors.orange[700]!),
      (Colors.blue[50]!, Colors.blue[700]!),
      (Colors.green[50]!, Colors.green[700]!),
      (Colors.purple[50]!, Colors.purple[700]!),
      (Colors.teal[50]!, Colors.teal[700]!),
      (Colors.pink[50]!, Colors.pink[700]!),
    ];

    final colorIndex = tag.hashCode.abs() % colors.length;
    final (bgColor, textColor) = colors[colorIndex];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: bgColor, borderRadius: .circular(6)),
      child: Text(
        tag.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: .w700,
          color: textColor,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
