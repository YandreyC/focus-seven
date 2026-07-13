import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:focus_seven/data/database/database_service.dart';
import 'package:focus_seven/data/models/task_model.dart';
import 'package:focus_seven/core/constants/enums.dart';
import 'dart:io';

void main() {
  late DatabaseService databaseService;
  final String testPath = '${Directory.current.path}/test/hive_test_db';

  setUpAll(() async {
    final directory = Directory(testPath);
    if (directory.existsSync()) {
      directory.deleteSync(recursive: true);
    }
    Hive.init(testPath);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TaskModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(TaskPriorityAdapter());
    }
  });

  setUp(() async {
    databaseService = DatabaseService();
    if (!Hive.isBoxOpen('tasks_box')) {
      await Hive.openBox<TaskModel>('tasks_box');
    }
    if (!Hive.isBoxOpen('settings_box')) {
      await Hive.openBox('settings_box');
    }
  });

  tearDown(() async {
    if (Hive.isBoxOpen('tasks_box')) {
      await Hive.box<TaskModel>('tasks_box').clear();
    }
  });

  tearDownAll(() async {
    await Hive.close();
  });

  group('DatabaseService CRUD', () {
    test('debe guardar y recuperar una tarea', () async {
      final task = TaskModel(
        id: '1',
        title: 'Tarea Persistida',
        dayOfWeek: 1,
        priority: TaskPriority.alta,
      );

      await databaseService.saveTask(task);
      final tasks = databaseService.getTasks();

      expect(tasks.length, 1);
      expect(tasks.first.title, 'Tarea Persistida');
    });

    test('debe eliminar una tarea', () async {
      final task = TaskModel(
        id: '2',
        title: 'Para eliminar',
        dayOfWeek: 2,
        priority: TaskPriority.baja,
      );

      await databaseService.saveTask(task);
      await databaseService.deleteTask('2');
      final tasks = databaseService.getTasks();

      expect(tasks.isEmpty, true);
    });
  });
}
