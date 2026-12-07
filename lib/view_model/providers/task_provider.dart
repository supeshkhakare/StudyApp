import 'package:flutter/material.dart';
import '../../data/models/task_model.dart';
import '../../data/repositories/task_repository.dart';

class TaskProvider with ChangeNotifier {
  final TaskRepository _repository;

  TaskProvider(this._repository);

  List<TaskModel> _tasks = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<TaskModel> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchTasks(String userId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _tasks = await _repository.fetchTasks(userId);
    } catch (e) {
      _errorMessage = e.toString();
      print('[ERROR] TaskProvider.fetchTasks: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addTask(String userId, String title) async {
    if (title.trim().isEmpty) return;

    // Optimistic UI update could be complex without ID, 
    // but we can add a temporary task if needed.
    // However, the user said "Update Provider list instantly (optimistic UI)".
    // Let's add it with a temp ID and then replace it or just wait for the real one.
    
    final tempTask = TaskModel(
      id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      title: title,
      createdAt: DateTime.now(),
    );

    _tasks.insert(0, tempTask);
    notifyListeners();

    try {
      final newTask = await _repository.addTask(userId, title);
      // Replace temp task with real task
      final index = _tasks.indexWhere((t) => t.id == tempTask.id);
      if (index != -1) {
        _tasks[index] = newTask;
        notifyListeners();
      }
    } catch (e) {
      // Rollback on error
      _tasks.removeWhere((t) => t.id == tempTask.id);
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> deleteTask(String taskId) async {
    // Optimistic UI update
    final deletedTaskIndex = _tasks.indexWhere((t) => t.id == taskId);
    if (deletedTaskIndex == -1) return;

    final deletedTask = _tasks[deletedTaskIndex];
    _tasks.removeAt(deletedTaskIndex);
    notifyListeners();

    try {
      await _repository.deleteTask(taskId);
    } catch (e) {
      // Rollback on error
      _tasks.insert(deletedTaskIndex, deletedTask);
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
}
