import 'package:flutter/material.dart';
import 'package:foodlens_ai/controllers/content_generator_controller.dart';
import 'package:foodlens_ai/controllers/detail_scroll_controller.dart';
import 'package:foodlens_ai/data/models/recipe_model.dart';
import 'package:foodlens_ai/widgets/detail_header.dart';
import 'package:foodlens_ai/widgets/detail_overview.dart';
import 'package:foodlens_ai/widgets/ingredient_item.dart';
import 'package:foodlens_ai/widgets/instruction_step.dart';
import 'package:foodlens_ai/widgets/nutritions_section.dart';
import 'package:provider/provider.dart';

class RecipeDetailScreen extends StatelessWidget {
  final RecipeModel recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DetailScrollController()),
        ChangeNotifierProvider(create: (_) => ContentGeneratorController()),
      ],
      child: _RecipeDetailScreenContent(recipe: recipe),
    );
  }
}

class _RecipeDetailScreenContent extends StatefulWidget {
  final RecipeModel recipe;

  const _RecipeDetailScreenContent({required this.recipe});

  @override
  State<_RecipeDetailScreenContent> createState() =>
      _RecipeDetailScreenContentState();
}

class _RecipeDetailScreenContentState
    extends State<_RecipeDetailScreenContent> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      context.read<DetailScrollController>().updateScrollPosition(
        _scrollController.offset,
      );
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ContentGeneratorController>().generateNutritionFact(
        widget.recipe.strMeal,
      );
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();

    super.dispose();
  }

  List<String> _parseInstructions(String instructions) {
    return instructions
        .split(RegExp(r'\r\n|\r|\n'))
        .where(
          (line) =>
              line.trim().isNotEmpty && !line.toLowerCase().contains('step'),
        )
        .toList();
  }

  List<MapEntry<String, String>> _getIngredientsWithMeasures() {
    final recipe = widget.recipe;
    final List<MapEntry<String, String>> result = [];

    for (int i = 0; i < recipe.ingredients.length; i++) {
      final ingredient = recipe.ingredients[i];
      final measure = i < recipe.measures.length ? recipe.measures[i] : '';
      result.add(MapEntry(ingredient, measure));
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final recipe = widget.recipe;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          DetailHeader(imageUrl: recipe.formattedImageUrl),

          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  DetailOverview(recipe: widget.recipe),

                  _buildSectionHeader(context, title: 'Nutrition Facts'),
                  const SizedBox(height: 12),
                  NutritionsSection(),
                  const SizedBox(height: 24),

                  _buildSectionHeader(
                    context,
                    title: 'Ingredients',
                    badge: '${recipe.ingredients.length} items',
                  ),
                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest.withAlpha(128),
                      borderRadius: .circular(12),
                      border: .all(
                        color: colorScheme.outlineVariant.withAlpha(77),
                      ),
                    ),
                    child: Column(
                      children: _getIngredientsWithMeasures().map((entry) {
                        return IngredientItem(
                          measure: entry.value,
                          ingredient: entry.key,
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 24),

                  _buildSectionHeader(context, title: 'Instructions'),
                  const SizedBox(height: 12),

                  if (recipe.strInstructions != null)
                    Column(
                      children: _buildInstructionSteps(
                        context,
                        _parseInstructions(recipe.strInstructions!),
                      ),
                    ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required String title,
    String? badge,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Text(
          title,
          style: textTheme.titleLarge?.copyWith(
            fontWeight: .bold,
            color: colorScheme.onSurface,
          ),
        ),
        if (badge != null) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius: .circular(6),
            ),
            child: Text(
              badge,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ],
    );
  }

  List<Widget> _buildInstructionSteps(
    BuildContext context,
    List<String> steps,
  ) {
    final List<Widget> widgets = [];

    for (int i = 0; i < steps.length; i++) {
      final isLast = i == steps.length - 1;

      widgets.add(
        InstructionStep(isLast: isLast, index: i, instruction: steps[i]),
      );
    }

    return widgets;
  }
}
