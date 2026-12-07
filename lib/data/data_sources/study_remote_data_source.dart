import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/subject_model.dart';
import '../models/video_model.dart';

class StudyRemoteDataSource {
  final SupabaseClient _supabase;

  StudyRemoteDataSource(this._supabase);

  Future<List<SubjectModel>> getSubjectsBySemester(int semester) async {
    try {
      final response = await _supabase
          .from('subjects')
          .select()
          .eq('semester', semester);
      
      return (response as List)
          .map((json) => SubjectModel.fromJson(json))
          .toList();
    } catch (e) {
      print('[DEBUG] Error fetching subjects: $e');
      return [];
    }
  }

  Future<List<VideoModel>> getVideosForSubjects(List<int> subjectIds) async {
    try {
      if (subjectIds.isEmpty) return [];
      
      print('[DEBUG] Querying videos for Subject IDs: $subjectIds');
      final response = await _supabase
          .from('videos')
          .select()
          .inFilter('subject_id', subjectIds);
      
      print('[DEBUG] Total videos fetched from DB: ${(response as List).length}');
      
      return response
          .map((json) => VideoModel.fromJson(json))
          .toList();
    } catch (e) {
      print('[DEBUG] Error fetching videos: $e');
      return [];
    }
  }

  Future<void> upsertUser(Map<String, dynamic> userData) async {
    try {
      print('[DEBUG] Upserting user to public.users: ${userData['email']}');
      await _supabase.from('users').upsert(userData);
      print('[DEBUG] Upsert successful');
    } catch (e) {
      print('[DEBUG] Error upserting user to public.users: $e');
      rethrow; // Rethrow to let repository handle the fallback logic
    }
  }

  Future<Map<String, dynamic>?> getUser(String userId) async {
    try {
      final response = await _supabase
          .from('users')
          .select()
          .eq('id', userId)
          .single();
      return response;
    } catch (e) {
      print('Error fetching user: $e');
      return null;
    }
  }
}
