import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../data/database/database_service.dart';
import '../data/models/task_model.dart';
import '../core/constants/enums.dart';
import 'task_state.dart';

/// [TaskCubit] gestiona el estado de las tareas e interactúa con [DatabaseService].
class TaskCubit extends Cubit<TaskState> {
  final DatabaseService _databaseService;

  TaskCubit(this._databaseService) : super(const TaskState());

  /// Carga las tareas desde la base de datos local.
  Future<void> loadTasks() async {
    emit(state.copyWith(status: TaskStatus.loading));
    try {
      final tasks = _databaseService.getTasks();
      emit(state.copyWith(
        status: TaskStatus.success,
        tasks: tasks,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: TaskStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  /// Añade una nueva tarea.
  Future<void> addTask({
    required String title,
    required int dayOfWeek,
    required TaskPriority priority,
    String description = '',
    int? startHour,
    int? startMinute,
    int? endHour,
    int? endMinute,
  }) async {
    try {
      final newTask = TaskModel(
        id: const Uuid().v4(),
        title: title,
        dayOfWeek: dayOfWeek,
        priority: priority,
        isCompleted: false,
        description: description,
        startHour: startHour,
        startMinute: startMinute,
        endHour: endHour,
        endMinute: endMinute,
      );

      await _databaseService.saveTask(newTask);
      
      final updatedTasks = List<TaskModel>.from(state.tasks)..add(newTask);
      emit(state.copyWith(tasks: updatedTasks));
    } catch (e) {
      emit(state.copyWith(
        status: TaskStatus.failure,
        errorMessage: 'Error al añadir tarea: $e',
      ));
    }
  }

  /// Actualiza una tarea existente.
  Future<void> updateTask(TaskModel updatedTask) async {
    try {
      await _databaseService.saveTask(updatedTask);
      
      final updatedTasks = state.tasks.map((t) => t.id == updatedTask.id ? updatedTask : t).toList();
      emit(state.copyWith(tasks: updatedTasks));
    } catch (e) {
      emit(state.copyWith(
        status: TaskStatus.failure,
        errorMessage: 'Error al actualizar tarea: $e',
      ));
    }
  }

  /// Cambia el estado de completado de una tarea.
  Future<void> toggleTaskStatus(String id) async {
    try {
      final taskIndex = state.tasks.indexWhere((t) => t.id == id);
      if (taskIndex != -1) {
        final task = state.tasks[taskIndex];
        final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
        
        await _databaseService.saveTask(updatedTask);
        
        final updatedTasks = List<TaskModel>.from(state.tasks);
        updatedTasks[taskIndex] = updatedTask;
        emit(state.copyWith(tasks: updatedTasks));
      }
    } catch (e) {
      emit(state.copyWith(
        status: TaskStatus.failure,
        errorMessage: 'Error al cambiar estado de tarea: $e',
      ));
    }
  }

  /// Elimina una tarea.
  Future<void> deleteTask(String id) async {
    try {
      await _databaseService.deleteTask(id);
      
      final updatedTasks = state.tasks.where((t) => t.id != id).toList();
      emit(state.copyWith(tasks: updatedTasks));
    } catch (e) {
      emit(state.copyWith(
        status: TaskStatus.failure,
        errorMessage: 'Error al eliminar tarea: $e',
      ));
    }
  }
}
