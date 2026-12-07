import 'package:flutter/material.dart';
import '../../data/repositories/performance_repository.dart';

class PerformanceProvider with ChangeNotifier {
  final PerformanceRepository _repository;

  PerformanceProvider(this._repository);

  Map<DateTime, int> _heatmapData = {};
  int _streakCount = 0;
  bool _isLoading = false;
  String? _errorMessage;

  Map<DateTime, int> get heatmapData => _heatmapData;
  int get streakCount => _streakCount;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> initialize(String userId) async {
    if (_isLoading) return;
    
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final year = DateTime.now().year;
      
      // Fetch both in parallel
      final results = await Future.wait<dynamic>([
        _repository.getActivityHeatmapData(userId, year),
        _repository.getStreakInfo(userId),
      ]);

      _heatmapData = results[0] as Map<DateTime, int>;
      final streakInfo = results[1] as Map<String, dynamic>;
      _streakCount = streakInfo['streak_count'] as int;

    } catch (e) {
      _errorMessage = "Failed to load performance data";
      print('[DEBUG] PerformanceProvider Error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
