import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import 'task_model.dart';

final taskRepositoryProvider = Provider((ref) => TaskRepository(ref.read(dioProvider)));

class TaskRepository {
  final dynamic _dio; // Dio instance

  TaskRepository(this._dio);

  Future<List<Task>> getTasks() async {
    final response = await _dio.get('/tasks');
    final List data = response.data['tasks'];
    return data.map((e) => Task.fromJson(e)).toList();
  }

  Future<void> createTask(String title, String description) async {
    await _dio.post('/tasks', data: {'title': title, 'description': description});
  }

  Future<void> updateTask(int id, String title, String description) async {
    await _dio.patch('/tasks/$id', data: {'title': title, 'description': description});
  }

  Future<void> toggleTask(int id) async {
    await _dio.patch('/tasks/$id/toggle');
  }

  Future<void> deleteTask(int id) async {
    await _dio.delete('/tasks/$id');
  }
}
