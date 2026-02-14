import 'package:flutter/material.dart';
import 'package:foodlens_ai/controllers/detail_scroll_controller.dart';
import 'package:provider/provider.dart';

class DetailHeader extends StatelessWidget {
  final String imageUrl;

  const DetailHeader({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Consumer<DetailScrollController>(
      builder: (_, controller, _) {
        final isScrolled = controller.isScrolled;
        final bgColor = isScrolled ? null : Colors.black.withValues(alpha: 0.3);
        final fgColor = isScrolled ? colorScheme.primary : Colors.white;

        return SliverAppBar(
          expandedHeight: 350,
          pinned: true,
          elevation: 0,
          leading: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: bgColor, shape: .circle),
            child: BackButton(color: fgColor),
          ),
          actions: [
            Container(
              margin: EdgeInsets.all(isScrolled ? 0 : 8),
              decoration: BoxDecoration(
                color: bgColor,
                shape: .circle,
                border: .all(color: Colors.white.withAlpha(77)),
              ),
              child: IconButton(
                icon: Icon(Icons.favorite_border, color: fgColor),
                onPressed: () {},
              ),
            ),
            Container(
              margin: EdgeInsets.all(isScrolled ? 0 : 8),
              decoration: BoxDecoration(
                color: bgColor,
                shape: .circle,
                border: .all(color: Colors.white.withAlpha(77)),
              ),
              child: IconButton(
                icon: Icon(Icons.share, color: fgColor),
                onPressed: () {},
              ),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: .expand,
              children: [
                Hero(
                  tag: imageUrl,
                  child: Image.network(
                    imageUrl,
                    fit: .cover,
                    loadingBuilder: (_, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: Colors.grey[300],
                        child: const Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (_, _, _) {
                      return Container(
                        color: Colors.grey[300],
                        child: Icon(
                          Icons.restaurant,
                          size: 80,
                          color: Colors.grey[500],
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: 150,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: .topCenter,
                        end: .bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withAlpha(150),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 100,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: .bottomCenter,
                        end: .topCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withAlpha(100),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
