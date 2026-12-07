import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task_model.dart';

class TaskRemoteDataSource {
  final SupabaseClient _client;

  TaskRemoteDataSource(this._client);

  Future<List<TaskModel>> fetchTasks(String userId) async {
    final response = await _client
        .from('user_tasks')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    
    return (response as List).map((json) => TaskModel.fromJson(json)).toList();
  }

  Future<TaskModel> addTask(String userId, String title) async {
    final response = await _client
        .from('user_tasks')
        .insert({
          'user_id': userId,
          'title': title,
        })
        .select()
        .single();
    
    return TaskModel.fromJson(response);
  }

  Future<void> deleteTask(String taskId) async {
    await _client
        .from('user_tasks')
        .delete()
        .eq('id', taskId);
  }
}
