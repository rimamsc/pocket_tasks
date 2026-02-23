import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/task.dart';

// States
class TasksState {

  TasksState({required this.tasks, this.isLoading = false});
  final List<Task> tasks;
  final bool isLoading;

  TasksState copyWith({List<Task>? tasks, bool? isLoading}) {
    return TasksState(
      tasks: tasks ?? this.tasks,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

// Cubit
class TasksCubit extends Cubit<TasksState> {

  TasksCubit() : super(TasksState(tasks: <Task>[])) {
    _initializeBox();
  }
  late Box<Task> _tasksBox;

  Future<void> _initializeBox() async {
    _tasksBox = Hive.box<Task>('tasks');
    await _loadTasks();
  }

  Future<void> _loadTasks() async {
    try {
      emit(state.copyWith(isLoading: true));
      final List<Task> tasks = _tasksBox.values.toList();
      emit(state.copyWith(tasks: tasks, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> addTask(String title, String description) async {
    try {
      const Uuid uuid = Uuid();
      final Task task = Task(
        id: uuid.v4(),
        title: title,
        description: description,
        createdAt: DateTime.now(),
      );
      await _tasksBox.put(task.id, task);
      await _loadTasks();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> toggleTask(String taskId) async {
    try {
      final Task? task = _tasksBox.get(taskId);
      if (task != null) {
        await _tasksBox.put(taskId, task.copyWith(isCompleted: !task.isCompleted));
        await _loadTasks();
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      await _tasksBox.delete(taskId);
      await _loadTasks();
    } catch (e) {
      rethrow;
    }
  }
}
