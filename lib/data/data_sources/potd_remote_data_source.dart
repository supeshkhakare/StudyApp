import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/potd_model.dart';

class POTDRemoteDataSource {
  final SupabaseClient _supabase;

  POTDRemoteDataSource(this._supabase);

  Future<POTDModel?> getPOTDBySemester(int semester) async {
    try {
      print('[DEBUG] POTDRemoteDataSource: Fetching for Semester: $semester');
      final response = await _supabase
          .from('daily_problems')
          .select('*')
          .eq('semester', semester)
          .maybeSingle();
      
      print('[DEBUG] POTDRemoteDataSource: Raw response: $response');
      
      if (response != null) {
        return POTDModel.fromJson(response);
      }
      return null;
    } catch (e) {
      print('[DEBUG] Error fetching POTD: $e');
      return null;
    }
  }

  Future<Map<String, dynamic>?> getUserPOTDStatus(String userId, String date) async {
    try {
      final response = await _supabase
          .from('user_potd_status')
          .select()
          .eq('user_id', userId)
          .eq('date', date)
          .maybeSingle();
      return response;
    } catch (e) {
      print('[DEBUG] Error fetching user POTD status: $e');
      return null;
    }
  }

  Future<void> submitUserResponse(Map<String, dynamic> responseData) async {
    try {
      await _supabase.from('user_potd_status').upsert(responseData);
    } catch (e) {
      print('[DEBUG] Error submitting POTD response: $e');
      throw e;
    }
  }

  Future<void> logActivity(String userId, String date) async {
    try {
      await _supabase.from('user_daily_activity').upsert({
        'user_id': userId,
        'date': date,
        'solved': true,
      });
    } catch (e) {
      print('[DEBUG] Error logging activity: $e');
      // We don't throw here to avoid blocking the main submission if heatmap fails
    }
  }

  Future<void> updateUserStreak(String userId, int newStreak, String lastDate) async {
    try {
      await _supabase.from('users').update({
        'streak_count': newStreak,
        'last_solved_date': lastDate,
      }).eq('id', userId);
    } catch (e) {
      print('[DEBUG] Error updating streak: $e');
    }
  }

  Future<Map<String, dynamic>?> getUserData(String userId) async {
    try {
      return await _supabase
          .from('users')
          .select('streak_count, last_solved_date')
          .eq('id', userId)
          .maybeSingle();
    } catch (e) {
      print('[DEBUG] Error fetching user streak data: $e');
      return null;
    }
  }

  Future<int> getUserSolvedCount(String userId) async {
    try {
      final response = await _supabase
          .from('user_potd_status')
          .select('id')
          .eq('user_id', userId)
          .eq('is_correct', true);
      return (response as List).length;
    } catch (e) {
      print('[DEBUG] Error fetching solved count: $e');
      return 0;
    }
  }
}
