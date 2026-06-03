import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../data/models/analysis_result.dart';

class CategoryIcon extends StatelessWidget {
  final AnalysisResult result;
  final double size;
  final bool animate;

  const CategoryIcon({
    super.key,
    required this.result,
    this.size = 80,
    this.animate = false,
  });

  @override
  Widget build(BuildContext context) {
    final iconContainer = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: result.categoryLightColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: result.categoryColor.withOpacity(0.25),
            blurRadius: 20,
            spreadRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(
        result.categoryIcon,
        color: result.categoryColor,
        size: size * 0.48,
      ),
    );

    if (!animate) return iconContainer;

    return iconContainer
        .animate()
        .scale(
          duration: 600.ms,
          curve: Curves.elasticOut,
          begin: const Offset(0.3, 0.3),
          end: const Offset(1.0, 1.0),
        )
        .fadeIn(duration: 300.ms);
  }
}
