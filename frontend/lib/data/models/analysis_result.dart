import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

enum WasteCategory { plastic, organic, metal,glass, paper, trash, unknown }

class AnalysisResult {
  final WasteCategory category;
  final double confidence;
  final String recycleInfo;
  final String rawClass;

  const AnalysisResult({
    required this.category,
    required this.confidence,
    required this.recycleInfo,
    required this.rawClass,
  });

  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    final rawClass = (json['class'] as String? ?? '').toLowerCase();
    return AnalysisResult(
      rawClass: rawClass,
      category: _parseCategory(rawClass),
      confidence: (json['confidence'] as num? ?? 0).toDouble(),
      recycleInfo: json['recycle_info'] as String? ?? '',
    );
  }

  static WasteCategory _parseCategory(String value) {
    return switch (value) {
      'glass' => WasteCategory.glass,
      'plastic' => WasteCategory.plastic,
      'organic' => WasteCategory.organic,
      'metal' => WasteCategory.metal,
      'paper' => WasteCategory.paper,
      'trash' => WasteCategory.trash,
      _ => WasteCategory.unknown,
    };
  }

  String get displayName => switch (category) {
        WasteCategory.glass => AppStrings.glass,
        WasteCategory.plastic => AppStrings.plastic,
        WasteCategory.organic => AppStrings.organic,
        WasteCategory.metal => AppStrings.metal,
        WasteCategory.paper => AppStrings.paper,
        WasteCategory.trash => AppStrings.trash,
        WasteCategory.unknown => rawClass,
      };

  Color get categoryColor => switch (category) {
        WasteCategory.glass => AppColors.glass,
        WasteCategory.plastic => AppColors.plastic,
        WasteCategory.organic => AppColors.organic,
        WasteCategory.metal => AppColors.metal,
        WasteCategory.paper => AppColors.paper,
        WasteCategory.trash => AppColors.trash,
        WasteCategory.unknown => AppColors.textSecondary,
      };

  Color get categoryLightColor => switch (category) {
        WasteCategory.glass => AppColors.glassLight,
        WasteCategory.plastic => AppColors.plasticLight,
        WasteCategory.organic => AppColors.organicLight,
        WasteCategory.metal => AppColors.metalLight,
        WasteCategory.paper => AppColors.paperLight,
        WasteCategory.trash => AppColors.trashLight,
        WasteCategory.unknown => AppColors.surface,
      };

  IconData get categoryIcon => switch (category) {
        WasteCategory.glass => Icons.hourglass_empty_rounded,
        WasteCategory.plastic => Icons.local_drink_rounded,
        WasteCategory.organic => Icons.eco_rounded,
        WasteCategory.metal => Icons.hardware_rounded,
        WasteCategory.paper => Icons.description_rounded,
        WasteCategory.trash => Icons.delete_rounded,
        WasteCategory.unknown => Icons.help_outline_rounded,
      };

  String get confidencePercent => '${(confidence * 100).toStringAsFixed(1)}%';

  Map<String, dynamic> toJson() => {
        'class': rawClass,
        'confidence': confidence,
        'recycle_info': recycleInfo,
      };
}
