import 'package:flutter/material.dart';
import '../../core/services/api_service.dart';
import '../../data/models/api_study_plan_model.dart';
import '../../data/models/planner_config_model.dart';

class StudyPlanProvider extends ChangeNotifier {
  final ApiService _apiService;

  StudyPlanProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  bool _isLoading = false;
  String? _errorMessage;
  List<ApiErrorDetail> _fieldErrors = [];
  ApiStudyPlanResponse? _generatedPlanResponse;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<ApiErrorDetail> get fieldErrors => _fieldErrors;
  ApiStudyPlanResponse? get generatedPlanResponse => _generatedPlanResponse;
  ApiStudyPlan? get plan => _generatedPlanResponse?.plan;
  List<String> get warnings => _generatedPlanResponse?.warnings ?? [];

  /// Helper to get error message for a specific field name
  String? getFieldError(String fieldName) {
    for (var err in _fieldErrors) {
      if (err.field != null && err.field!.toLowerCase().contains(fieldName.toLowerCase())) {
        return err.message;
      }
    }
    return null;
  }

  void clearError() {
    _errorMessage = null;
    _fieldErrors = [];
    notifyListeners();
  }

  /// Generate study plan by submitting user form data to FastAPI
  Future<bool> generatePlan({
    required List<PlannerSubjectConfig> subjects,
    required DateTime examDate,
    required int availableHoursPerDay,
    required TimeOfDay startTime,
    required int sessionDuration,
    required int breakDuration,
    required Set<String> availableDays,
    String? optionalTopicsText,
  }) async {
    if (_isLoading) return false;

    _isLoading = true;
    _errorMessage = null;
    _fieldErrors = [];
    notifyListeners();

    try {
      // 1. Build list of optional topics by parsing text if present
      // Example format: "Java: OOP, Inheritance | DBMS: SQL, Normalization" or comma-separated
      final Map<String, List<String>> subjectTopicsMap = {};
      if (optionalTopicsText != null && optionalTopicsText.trim().isNotEmpty) {
        final segments = optionalTopicsText.split('|');
        for (var segment in segments) {
          if (segment.contains(':')) {
            final parts = segment.split(':');
            final subName = parts[0].trim().toLowerCase();
            final topicsList = parts[1]
                .split(',')
                .map((t) => t.trim())
                .where((t) => t.isNotEmpty)
                .toList();
            subjectTopicsMap[subName] = topicsList;
          } else {
            // General topics list applied to first subject
            final topicsList = segment
                .split(',')
                .map((t) => t.trim())
                .where((t) => t.isNotEmpty)
                .toList();
            if (subjects.isNotEmpty) {
              final firstSubName = subjects.first.name.trim().toLowerCase();
              subjectTopicsMap.putIfAbsent(firstSubName, () => []).addAll(topicsList);
            }
          }
        }
      }

      // 2. Format exam date in YYYY-MM-DD
      final examDateFormatted =
          "${examDate.year.toString().padLeft(4, '0')}-${examDate.month.toString().padLeft(2, '0')}-${examDate.day.toString().padLeft(2, '0')}";

      // 3. Build SubjectInputModel items
      final List<SubjectInputModel> subjectInputs = [];
      for (var sub in subjects) {
        if (sub.name.trim().isEmpty) continue;

        // Map difficulty: integer representation matching FastAPI (Easy: 30, Medium: 60, Hard: 90) or label
        final diffVal = sub.difficulty.label; // e.g. "Medium"

        final subKey = sub.name.trim().toLowerCase();
        final topics = subjectTopicsMap[subKey];

        subjectInputs.add(
          SubjectInputModel(
            name: sub.name.trim(),
            difficulty: diffVal,
            preparation: sub.preparationPercentage.clamp(0, 100),
            examDate: examDateFormatted,
            topics: (topics != null && topics.isNotEmpty) ? topics : null,
          ),
        );
      }

      // 4. Map available days to full English names
      final dayMap = {
        'Mon': 'Monday',
        'Tue': 'Tuesday',
        'Wed': 'Wednesday',
        'Thu': 'Thursday',
        'Fri': 'Friday',
        'Sat': 'Saturday',
        'Sun': 'Sunday',
      };
      final mappedDays = availableDays
          .map((d) => dayMap[d] ?? d)
          .toList();

      // 5. Format start time in HH:MM (24-hour)
      final hour24 = startTime.hour.toString().padLeft(2, '0');
      final min24 = startTime.minute.toString().padLeft(2, '0');
      final timeFormatted = "$hour24:$min24";

      // 6. Start date: if today's start time has passed, or standard start date
      final now = DateTime.now();
      final startDateFormatted =
          "${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

      final request = StudyPlanRequestModel(
        subjects: subjectInputs,
        availableHoursPerDay: availableHoursPerDay,
        studyStartTime: timeFormatted,
        sessionDuration: sessionDuration,
        breakDuration: breakDuration,
        availableDays: mappedDays,
        startDate: startDateFormatted,
      );

      _generatedPlanResponse = await _apiService.generateStudyPlan(request);
      _isLoading = false;
      notifyListeners();
      return true;
    } on ApiPlanException catch (apiErr) {
      _isLoading = false;
      _errorMessage = apiErr.message;
      _fieldErrors = apiErr.errors;
      notifyListeners();
      return false;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'An unexpected error occurred: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }
}
