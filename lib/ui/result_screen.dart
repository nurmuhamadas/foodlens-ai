import 'package:flutter/material.dart';
import 'package:foodlens_ai/controllers/image_classification_controller.dart';
import 'package:foodlens_ai/controllers/image_crop_controller.dart';
import 'package:foodlens_ai/controllers/recipe_controller.dart';
import 'package:foodlens_ai/widgets/recipe_list.dart';
import 'package:foodlens_ai/widgets/result_preview_card.dart';
import 'package:provider/provider.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analysis Result'), centerTitle: true),
      body: SafeArea(
        child: Consumer2<ImageCropController, ImageClassificationController>(
          builder: (context, cropController, classificationController, _) {
            final croppedImagePath = cropController.croppedImagePath;
            final finalName = classificationController.finalName;
            final finalScore = classificationController.finalScore;

            if (croppedImagePath == null ||
                finalName == null ||
                finalScore == null) {
              return const Center(child: Text('No result available'));
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  ResultPreviewCard(
                    name: finalName,
                    confidenceScore: finalScore,
                    imagePath: croppedImagePath,
                  ),
                  const SizedBox(height: 24),
                  ChangeNotifierProvider(
                    create: (_) => RecipeController(),
                    child: RecipeList(foodName: finalName),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
