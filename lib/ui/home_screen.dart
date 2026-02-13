import 'package:flutter/material.dart';
import 'package:foodlens_ai/static/navigation_route.dart';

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
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 80,
                ),
                child: Container(
                  width: .infinity,
                  height: 300,
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: .circular(48),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.15),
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
