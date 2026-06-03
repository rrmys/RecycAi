import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../data/models/analysis_result.dart';
import '../data/models/history_item.dart';
import '../data/services/api_service.dart';
import '../data/services/history_service.dart';

enum AnalysisState { idle, loading, success, error }

class AnalysisProvider extends ChangeNotifier {
  final ApiService _apiService;
  final HistoryService _historyService;
  final ImagePicker _imagePicker;
  final _uuid = const Uuid();

  AnalysisProvider({
    ApiService? apiService,
    HistoryService? historyService,
    ImagePicker? imagePicker,
  })  : _apiService = apiService ?? ApiService(),
        _historyService = historyService ?? HistoryService(),
        _imagePicker = imagePicker ?? ImagePicker();

  AnalysisState _state = AnalysisState.idle;
  AnalysisResult? _result;
  File? _selectedImage;
  String? _errorMessage;
  List<HistoryItem> _history = [];

  AnalysisState get state => _state;
  AnalysisResult? get result => _result;
  File? get selectedImage => _selectedImage;
  String? get errorMessage => _errorMessage;
  List<HistoryItem> get history => List.unmodifiable(_history);
  List<HistoryItem> get recentHistory => _history.take(5).toList();

  Future<void> loadHistory() async {
    _history = await _historyService.getHistory();
    notifyListeners();
  }

  Future<File?> pickImage(ImageSource source) async {
    final picked = await _imagePicker.pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: 1024,
      maxHeight: 1024,
    );
    if (picked == null) return null;
    _selectedImage = File(picked.path);
    notifyListeners();
    return _selectedImage;
  }

  Future<bool> analyzeImage(File imageFile) async {
    _state = AnalysisState.loading;
    _errorMessage = null;
    _result = null;
    notifyListeners();

    try {
      final analysisResult = await _apiService.analyzeImage(imageFile);
      _result = analysisResult;
      _state = AnalysisState.success;

      final item = HistoryItem(
        id: _uuid.v4(),
        result: analysisResult,
        imagePath: imageFile.path,
        analyzedAt: DateTime.now(),
      );
      await _historyService.addItem(item);
      await loadHistory();

      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _state = AnalysisState.error;
      notifyListeners();
      return false;
    } catch (_) {
      _errorMessage = 'Something went wrong. Please try again.';
      _state = AnalysisState.error;
      notifyListeners();
      return false;
    }
  }

  Future<void> clearHistory() async {
    await _historyService.clearHistory();
    _history = [];
    notifyListeners();
  }

  Future<void> removeHistoryItem(String id) async {
    await _historyService.removeItem(id);
    _history.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void reset() {
    _state = AnalysisState.idle;
    _result = null;
    _selectedImage = null;
    _errorMessage = null;
    notifyListeners();
  }
}
