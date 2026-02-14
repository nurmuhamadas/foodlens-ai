import 'package:flutter/material.dart';
import 'package:foodlens_ai/controllers/content_generator_controller.dart';
import 'package:foodlens_ai/static/nutrition_result.dart';
import 'package:foodlens_ai/widgets/common_state_widget.dart';
import 'package:foodlens_ai/widgets/nutrition_card.dart';
import 'package:provider/provider.dart';

class NutritionsSection extends StatelessWidget {
  const NutritionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ContentGeneratorController>(
      builder: (context, controller, _) {
        final state = controller.state;
        final nutrition = state is NutritionLoadedState ? state.data : null;

        return CommonStateWidget(
          isLoading: state is NutritionLoadingState,
          hasError: state is NutritionErrorState,
          hasNoResult: state is NutritionNoneState,
          error: state is NutritionErrorState ? state.error : null,
          onRetry: controller.retry,
          child: GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              NutritionCard(
                icon: Icons.local_fire_department,
                value: '${nutrition?.calories}',
                label: 'Calories',
                color: Colors.orange,
              ),
              NutritionCard(
                icon: Icons.fitness_center,
                value: '${nutrition?.protein}g',
                label: 'Protein',
                color: Colors.blue,
              ),
              NutritionCard(
                icon: Icons.grain,
                value: '${nutrition?.carbs}g',
                label: 'Carbs',
                color: Colors.amber,
              ),
              NutritionCard(
                icon: Icons.water_drop,
                value: '${nutrition?.fat}g',
                label: 'Fat',
                color: Colors.red,
              ),
              NutritionCard(
                icon: Icons.grass,
                value: '${nutrition?.fiber}g',
                label: 'Fiber',
                color: Colors.green,
              ),
            ],
          ),
        );
      },
    );
  }
}
