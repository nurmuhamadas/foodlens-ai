import 'dart:io';

import 'package:flutter/material.dart';
import 'package:foodlens_ai/controllers/image_classification_controller.dart';
import 'package:foodlens_ai/controllers/image_crop_controller.dart';
import 'package:foodlens_ai/static/navigation_route.dart';
import 'package:foodlens_ai/widgets/action_button.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                width: .infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: 'Hello, ',
                        style: textTheme.headlineMedium?.copyWith(
                          fontWeight: .bold,
                        ),
                        children: [
                          TextSpan(
                            text: 'Chef!',
                            style: textTheme.headlineMedium?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: .bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'What would you like to cook today?',
                      style: textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Consumer2<ImageCropController, ImageClassificationController>(
                builder: (context, cropController, classificationController, _) {
                  final croppedImagePath = cropController.croppedImagePath;
                  final isAnalyzing = classificationController.isAnalyzing;

                  if (croppedImagePath != null) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 24,
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: .infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: .circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withAlpha(38),
                                  spreadRadius: 5,
                                  blurRadius: 20,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: .circular(24),
                              child: Image.file(
                                File(croppedImagePath),
                                fit: .cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: .spaceEvenly,
                            children: [
                              ActionButton(
                                icon: Icons.delete_outline,
                                label: 'Delete',
                                color: Colors.red,
                                onTap: () {
                                  cropController.clear();
                                },
                              ),

                              ActionButton(
                                icon: Icons.camera_alt_outlined,
                                label: 'Retake',
                                color: colorScheme.primary,
                                onTap: () {
                                  cropController.clear();
                                  Navigator.of(
                                    context,
                                  ).pushNamed(NavigationRoute.cameraRoute.name);
                                },
                              ),

                              ActionButton(
                                icon: Icons.crop,
                                label: 'Recrop',
                                color: colorScheme.primary,
                                onTap: () async {
                                  await cropController.cropImage();
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          SizedBox(
                            width: .infinity,
                            height: 56,
                            child: FilledButton(
                              onPressed: isAnalyzing
                                  ? null
                                  : () async {
                                      await classificationController
                                          .runClassificationFromPath(
                                            croppedImagePath,
                                          );

                                      if (!context.mounted) return;

                                      if (classificationController.finalName !=
                                          null) {
                                        Navigator.of(context).pushNamed(
                                          NavigationRoute.resultRoute.name,
                                        );
                                      } else {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Failed to analyze image. Please try again.',
                                            ),
                                          ),
                                        );
                                      }
                                    },
                              child: isAnalyzing
                                  ? const SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(
                                      'Analyze',
                                      style: textTheme.bodyLarge?.copyWith(
                                        color: Colors.white,
                                        fontWeight: .bold,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 80,
                    ),
                    child: Container(
                      width: .infinity,
                      height: 300,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 24,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: .circular(48),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withAlpha(38),
                            spreadRadius: 5,
                            blurRadius: 20,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                Navigator.of(
                                  context,
                                ).pushNamed(NavigationRoute.cameraRoute.name);
                              },
                              child: Center(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: colorScheme.primary,
                                    borderRadius: .circular(50),
                                  ),
                                  width: 100,
                                  height: 100,
                                  child: Icon(
                                    Icons.camera_alt,
                                    color: colorScheme.onPrimary,
                                    size: 36,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Text(
                            'Scan Food',
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: .bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Try scanning your food to identify ingredients instantly',
                            textAlign: .center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
