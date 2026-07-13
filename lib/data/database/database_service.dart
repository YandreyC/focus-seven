import 'package:hive_flutter/hive_flutter.dart';
import '../models/task_model.dart';
import '../../core/constants/enums.dart';

/// [DatabaseService] handles all local persistence operations using Hive.
class DatabaseService {
  static const String _tasksBoxName = 'tasks_box';
  static const String _settingsBoxName = 'settings_box';

  /// Initializes Hive and registers TypeAdapters.
  Future<void> init() async {
    await Hive.initFlutter();
    
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TaskModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(TaskPriorityAdapter());
    }
    
    await Hive.openBox<TaskModel>(_tasksBoxName);
    await Hive.openBox(_settingsBoxName);
  }

  /// Returns a list of all tasks stored locally.
  List<TaskModel> getTasks() {
    final box = Hive.box<TaskModel>(_tasksBoxName);
    return box.values.toList();
  }

  /// Saves a new task or updates an existing one.
  Future<void> saveTask(TaskModel task) async {
    final box = Hive.box<TaskModel>(_tasksBoxName);
    await box.put(task.id, task);
  }

  /// Deletes a task by its ID.
  Future<void> deleteTask(String id) async {
    final box = Hive.box<TaskModel>(_tasksBoxName);
    await box.delete(id);
  }

  /// Theme Persistence
  Future<void> saveThemeMode(String mode) async {
    final box = Hive.box(_settingsBoxName);
    await box.put('theme_mode', mode);
  }

  String getThemeMode() {
    final box = Hive.box(_settingsBoxName);
    return box.get('theme_mode', defaultValue: 'system');
  }
}
