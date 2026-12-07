import '../data_sources/performance_remote_data_source.dart';

class PerformanceRepository {
  final PerformanceRemoteDataSource _remoteDataSource;

  PerformanceRepository(this._remoteDataSource);

  Future<Map<DateTime, int>> getActivityHeatmapData(String userId, int year) async {
    final data = await _remoteDataSource.getUserActivity(userId, year);
    
    Map<DateTime, int> heatmapData = {};
    for (var row in data) {
      final dateStr = row['date'] as String;
      final date = DateTime.parse(dateStr);
      // For heatmap_calendar, we usually provide intensity (e.g. 1-10)
      // Here we just use 1 for solved
      heatmapData[DateTime(date.year, date.month, date.day)] = 1;
    }
    return heatmapData;
  }

  Future<Map<String, dynamic>> getStreakInfo(String userId) async {
    final data = await _remoteDataSource.getUserStreakData(userId);
    return {
      'streak_count': data?['streak_count'] ?? 0,
      'last_solved_date': data?['last_solved_date'],
    };
  }
}
