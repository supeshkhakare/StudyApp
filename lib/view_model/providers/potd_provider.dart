import 'package:flutter/material.dart';
import '../../data/models/potd_model.dart';
import '../../data/repositories/potd_repository.dart';

class POTDProvider with ChangeNotifier {
  final POTDRepository _repository;

  POTDProvider(this._repository);

  POTDModel? _currentPOTD;
  String? _selectedOption; // A, B, C, D
  bool _isSubmitted = false;
  bool _isCorrect = false;
  bool _isLoading = false;
  String? _errorMessage;
  int _streakCount = 0;
  int _solvedCount = 0;

  POTDModel? get currentPOTD => _currentPOTD;
  String? get selectedOption => _selectedOption;
  bool get isSubmitted => _isSubmitted;
  bool get isCorrect => _isCorrect;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get streakCount => _streakCount;
  int get solvedCount => _solvedCount;

  bool _hasFetchedInSession = false;

  Future<void> initialize(int semester, String userId) async {
    print('[DEBUG] POTDProvider: Initializing for Semester $semester, User $userId');
    
    // 1. Try loading from cache first for instant UI
    final cachedPOTD = _repository.getCachedPOTD();
    if (cachedPOTD != null) {
      print('[DEBUG] POTDProvider: Found cached POTD');
      _currentPOTD = cachedPOTD;
      notifyListeners();
    } else {
      print('[DEBUG] POTDProvider: No cached POTD found');
    }

    if (userId.isNotEmpty) {
      await fetchUserStats(userId);
    }

    // 2. Fetch from remote if not already fetched in this session
    if (_hasFetchedInSession) {
      print('[DEBUG] POTDProvider: Already fetched in this session, skipping');
      return;
    }

    print('[DEBUG] POTDProvider: Fetching from remote...');
    _isLoading = _currentPOTD == null; // Only show main loader if no cache
    _errorMessage = null;
    if (_isLoading) notifyListeners();

    try {
      final remotePOTD = await _repository.getPOTD(semester);
      print('[DEBUG] POTDProvider: Remote fetch result: ${remotePOTD?.question ?? 'NULL'}');
      
      final today = DateTime.now().toIso8601String().split('T').first;
      
      // Always fetch submission status from remote to be sure
      final userStatus = await _repository.getUserStatus(userId, today);
      print('[DEBUG] POTDProvider: User status result: ${userStatus != null ? 'Found' : 'Not Found'}');
      
      bool needsNotify = false;

      if (remotePOTD != null && remotePOTD.question != _currentPOTD?.question) {
        _currentPOTD = remotePOTD;
        needsNotify = true;
      }

      if (userStatus != null) {
        _isSubmitted = true;
        _selectedOption = userStatus['selected_option'];
        _isCorrect = userStatus['is_correct'] ?? false;
        needsNotify = true;
      } else {
        // Reset status if no submission for today
        if (_isSubmitted) {
          _isSubmitted = false;
          _selectedOption = null;
          _isCorrect = false;
          needsNotify = true;
        }
      }

      _hasFetchedInSession = true;
      if (needsNotify) notifyListeners();
    } catch (e) {
      if (_currentPOTD == null) {
        _errorMessage = "Failed to load Problem of the Day";
      }
      print('[DEBUG] POTDProvider Error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchUserStats(String userId) async {
    if (userId.isEmpty) return;
    try {
      final stats = await _repository.getUserStats(userId);
      _streakCount = stats['streak_count'] ?? 0;
      _solvedCount = stats['solved_count'] ?? 0;
      notifyListeners();
    } catch (e) {
      print('[DEBUG] POTDProvider fetchUserStats Error: $e');
    }
  }

  void selectOption(String option) {
    if (_isSubmitted) return;
    _selectedOption = option;
    notifyListeners();
  }

  Future<void> submitAnswer(String userId) async {
    if (_selectedOption == null || _currentPOTD == null || _isSubmitted) return;

    // 1. Instant UI Feedback
    _isCorrect = _selectedOption == _currentPOTD!.correctAnswer;
    _isSubmitted = true;
    _isLoading = true;
    if (_isCorrect) {
      _solvedCount++;
      _streakCount = _streakCount == 0 ? 1 : _streakCount + 1;
    }
    notifyListeners();

    try {
      final today = DateTime.now().toIso8601String().split('T').first;
      
      // 2. Persist to Supabase in background
      await _repository.submitResponse(
        userId: userId,
        date: today,
        selectedOption: _selectedOption!,
        isCorrect: _isCorrect,
      );

      // Refresh actual stats from database
      await fetchUserStats(userId);
    } catch (e) {
      // If DB submission fails, we still keep the UI state for UX
      // but log the error. We could optionally reset _isSubmitted if critical.
      print('[DEBUG] POTDProvider Submit Error: $e');
      _errorMessage = "Answer saved locally, but failed to sync with server.";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
