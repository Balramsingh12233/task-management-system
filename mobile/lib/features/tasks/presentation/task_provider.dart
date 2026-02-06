import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/task_model.dart';
import '../data/task_repository.dart';

final taskListProvider = FutureProvider<List<Task>>((ref) async {
  final repository = ref.read(taskRepositoryProvider);
  return repository.getTasks();
});

class TaskController extends StateNotifier<AsyncValue<void>> {
  final TaskRepository _repository;
  final Ref _ref;

  TaskController(this._repository, this._ref) : super(const AsyncData(null));

  Future<void> createTask(String title, String description) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _repository.createTask(title, description);
      // ignore: unused_result
      _ref.refresh(taskListProvider);
    });
  }

  Future<void> updateTask(int id, String title, String description) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _repository.updateTask(id, title, description);
      // ignore: unused_result
      _ref.refresh(taskListProvider);
    });
  }

  Future<void> toggleTask(int id) async {
    await _repository.toggleTask(id);
    // ignore: unused_result
    _ref.refresh(taskListProvider);
  }

  Future<void> deleteTask(int id) async {
    await _repository.deleteTask(id);
    // ignore: unused_result
    _ref.refresh(taskListProvider);
  }
}

final taskControllerProvider = StateNotifierProvider<TaskController, AsyncValue<void>>((ref) {
  return TaskController(ref.read(taskRepositoryProvider), ref);
});
