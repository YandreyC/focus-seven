import 'package:equatable/equatable.dart';
import '../data/models/task_model.dart';

/// Status of the task loading/operations.
enum TaskStatus { initial, loading, success, failure }

/// [TaskState] holds the state for the [TaskCubit].
class TaskState extends Equatable {
  final List<TaskModel> tasks;
  final TaskStatus status;
  final String? errorMessage;

  const TaskState({
    this.tasks = const [],
    this.status = TaskStatus.initial,
    this.errorMessage,
  });

  /// Returns a copy of the state with updated fields.
  TaskState copyWith({
    List<TaskModel>? tasks,
    TaskStatus? status,
    String? errorMessage,
  }) {
    return TaskState(
      tasks: tasks ?? this.tasks,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [tasks, status, errorMessage];
}
