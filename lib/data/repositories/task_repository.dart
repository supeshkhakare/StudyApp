import '../data_sources/task_remote_data_source.dart';
import '../models/task_model.dart';

class TaskRepository {
  final TaskRemoteDataSource _remoteDataSource;

  TaskRepository(this._remoteDataSource);

  Future<List<TaskModel>> fetchTasks(String userId) {
    return _remoteDataSource.fetchTasks(userId);
  }

  Future<TaskModel> addTask(String userId, String title) {
    return _remoteDataSource.addTask(userId, title);
  }

  Future<void> deleteTask(String taskId) {
    return _remoteDataSource.deleteTask(taskId);
  }
}
