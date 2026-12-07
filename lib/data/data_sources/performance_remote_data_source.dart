import 'package:supabase_flutter/supabase_flutter.dart';

class PerformanceRemoteDataSource {
  final SupabaseClient _supabase;

  PerformanceRemoteDataSource(this._supabase);

  Future<List<Map<String, dynamic>>> getUserActivity(String userId, int year) async {
    try {
      final startDate = '$year-01-01';
      final endDate = '$year-12-31';

      final response = await _supabase
          .from('user_daily_activity')
          .select()
          .eq('user_id', userId)
          .gte('date', startDate)
          .lte('date', endDate)
          .eq('solved', true);
      
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('[DEBUG] Error fetching activity: $e');
      return [];
    }
  }

  Future<Map<String, dynamic>?> getUserStreakData(String userId) async {
    try {
      final response = await _supabase
          .from('users')
          .select('streak_count, last_solved_date')
          .eq('id', userId)
          .maybeSingle();
      
      return response;
    } catch (e) {
      print('[DEBUG] Error fetching streak: $e');
      return null;
    }
  }
}
