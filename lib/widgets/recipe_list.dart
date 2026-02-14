import 'package:flutter/material.dart';
import 'package:foodlens_ai/controllers/image_classification_controller.dart';
import 'package:foodlens_ai/controllers/recipe_controller.dart';
import 'package:foodlens_ai/data/models/recipe_model.dart';
import 'package:foodlens_ai/static/recipe_list_result.dart';
import 'package:foodlens_ai/widgets/recipe_card.dart';
import 'package:foodlens_ai/widgets/common_state_widget.dart';
import 'package:provider/provider.dart';

class RecipeList extends StatefulWidget {
  final String foodName;

  const RecipeList({super.key, required this.foodName});

  @override
  State<RecipeList> createState() => _RecipeListState();
}

class _RecipeListState extends State<RecipeList> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final score =
          context.read<ImageClassificationController>().finalScore ?? 0;
      if (score > 0.15) {
        context.read<RecipeController>().searchRecipes(widget.foodName);
      }
    });
  }

  @override
  void didUpdateWidget(covariant RecipeList oldWidget) {
    super.didUpdateWidget(oldWidget);

    final score = context.read<ImageClassificationController>().finalScore ?? 0;

    if (oldWidget.foodName != widget.foodName && score > 0.15) {
      context.read<RecipeController>().searchRecipes(widget.foodName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Consumer<RecipeController>(
      builder: (context, controller, _) {
        final state = controller.state;
        final isLoading = state is RecipeListLoadingState;
        final hasError = state is RecipeListErrorState;
        final hasNoResult =
            state is RecipeListLoadedState && state.data.meals.isEmpty;
        final error = state is RecipeListErrorState ? state.error : null;
        final recipes = state is RecipeListLoadedState
            ? state.data.meals
            : <RecipeModel>[];

        return Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.menu_book_outlined,
                  size: 20,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Related Recipes',
                  style: textTheme.titleMedium?.copyWith(fontWeight: .w700),
                ),
              ],
            ),
            const SizedBox(height: 12),

            CommonStateWidget(
              isLoading: isLoading,
              hasError: hasError,
              hasNoResult: hasNoResult,
              error: error,
              onRetry: controller.retry,
              emptyMessage:
                  'No recipes found for "${widget.foodName}". Try a different search term.',
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recipes.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (_, index) {
                  return RecipeCard(recipe: recipes[index]);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
