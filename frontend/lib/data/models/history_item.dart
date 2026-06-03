import 'dart:convert';
import 'analysis_result.dart';

class HistoryItem {
  final String id;
  final AnalysisResult result;
  final String imagePath;
  final DateTime analyzedAt;

  const HistoryItem({
    required this.id,
    required this.result,
    required this.imagePath,
    required this.analyzedAt,
  });

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      id: json['id'] as String,
      result: AnalysisResult.fromJson(
        jsonDecode(json['result'] as String) as Map<String, dynamic>,
      ),
      imagePath: json['imagePath'] as String,
      analyzedAt: DateTime.parse(json['analyzedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'result': jsonEncode(result.toJson()),
        'imagePath': imagePath,
        'analyzedAt': analyzedAt.toIso8601String(),
      };
}
