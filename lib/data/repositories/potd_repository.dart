import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../data_sources/potd_remote_data_source.dart';
import '../models/potd_model.dart';

class POTDRepository {
  final POTDRemoteDataSource _remoteDataSource;
  final SharedPreferences _prefs;

  POTDRepository(this._remoteDataSource, this._prefs);

  static const String _potdCacheKey = 'cached_potd';
  static const String _potdDateKey = 'cached_potd_date';

  Future<POTDModel?> getPOTD(int semester) async {
    final potd = await _remoteDataSource.getPOTDBySemester(semester);
    if (potd != null) {
      await cachePOTD(potd);
    }
    return potd;
  }

  POTDModel? getCachedPOTD() {
    final jsonString = _prefs.getString(_potdCacheKey);
    if (jsonString != null) {
      try {
        final Map<String, dynamic> jsonMap = json.decode(jsonString);
        return POTDModel.fromJson(jsonMap);
      } catch (e) {
        print('[DEBUG] Error decoding cached POTD: $e');
        return null;
      }
    }
    return null;
  }

  Future<void> cachePOTD(POTDModel potd) async {
    try {
      final jsonString = json.encode(potd.toJson());
      await _prefs.setString(_potdCacheKey, jsonString);
      await _prefs.setString(_potdDateKey, DateTime.now().toIso8601String().split('T').first);
    } catch (e) {
      print('[DEBUG] Error caching POTD: $e');
    }
  }

  String? getCachedDate() {
    return _prefs.getString(_potdDateKey);
  }

  Future<Map<String, dynamic>?> getUserStatus(String userId, String date) async {
    return await _remoteDataSource.getUserPOTDStatus(userId, date);
  }

  Future<void> submitResponse({
    required String userId,
    required String date,
    required String selectedOption,
    required bool isCorrect,
  }) async {
    // 1. Save Answer
    final responseData = {
      'user_id': userId,
      'date': date,
      'selected_option': selectedOption,
      'is_correct': isCorrect,
      'created_at': DateTime.now().toIso8601String(),
    };
    await _remoteDataSource.submitUserResponse(responseData);

    // 2. Log Activity (Heatmap)
    await _remoteDataSource.logActivity(userId, date);

    // 3. Update Streak Logic
    try {
      final userData = await _remoteDataSource.getUserData(userId);
      int streakCount = userData?['streak_count'] ?? 0;
      String? lastSolvedDateStr = userData?['last_solved_date'];

      final today = DateTime.parse(date);
      int newStreak = streakCount;

      if (lastSolvedDateStr == null) {
        // Case 1: First time solving
        newStreak = 1;
      } else {
        final lastDate = DateTime.parse(lastSolvedDateStr);
        final difference = today.difference(lastDate).inDays;

        if (difference == 1) {
          // Case 2: Continuous solving
          newStreak = streakCount + 1;
        } else if (difference > 1) {
          // Case 3: Missed a day
          newStreak = 1;
        } else if (difference == 0) {
          // Case 4: Already solved today (Do nothing)
          return; 
        }
      }

      // 4. Update User Table
      await _remoteDataSource.updateUserStreak(userId, newStreak, date);
    } catch (e) {
      print('[DEBUG] Error calculating streak: $e');
    }
  }

  Future<Map<String, int>> getUserStats(String userId) async {
    try {
      final userDataFuture = _remoteDataSource.getUserData(userId);
      final solvedCountFuture = _remoteDataSource.getUserSolvedCount(userId);

      final results = await Future.wait([userDataFuture, solvedCountFuture]);
      final userData = results[0] as Map<String, dynamic>?;
      final solvedCount = results[1] as int;

      final streakCount = (userData?['streak_count'] as int?) ?? 0;

      return {
        'streak_count': streakCount,
        'solved_count': solvedCount,
      };
    } catch (e) {
      print('[DEBUG] Error fetching user POTD stats: $e');
      return {
        'streak_count': 0,
        'solved_count': 0,
      };
    }
  }
}
