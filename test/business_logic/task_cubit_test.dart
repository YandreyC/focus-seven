import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:focus_seven/business_logic/task_cubit.dart';
import 'package:focus_seven/business_logic/task_state.dart';
import 'package:focus_seven/data/database/database_service.dart';
import 'package:focus_seven/data/models/task_model.dart';
import 'package:focus_seven/core/constants/enums.dart';

class MockDatabaseService extends Mock implements DatabaseService {}

class FakeTaskModel extends Fake implements TaskModel {}

void main() {
  late TaskCubit taskCubit;
  late MockDatabaseService mockDatabaseService;

  setUpAll(() {
    registerFallbackValue(FakeTaskModel());
  });

  setUp(() {
    mockDatabaseService = MockDatabaseService();
    taskCubit = TaskCubit(mockDatabaseService);
  });

  tearDown(() {
    taskCubit.close();
  });

  group('TaskCubit', () {
    final testTask = TaskModel(
      id: '1',
      title: 'Prueba',
      dayOfWeek: 1,
      priority: TaskPriority.baja,
    );

    test('estado inicial es correcto', () {
      expect(taskCubit.state, const TaskState());
    });

    test('loadTasks emite éxito con tareas', () async {
      when(() => mockDatabaseService.getTasks()).thenReturn([testTask]);

      await taskCubit.loadTasks();

      expect(taskCubit.state.status, TaskStatus.success);
      expect(taskCubit.state.tasks, [testTask]);
    });

    test('addTask actualiza estado y llama a base de datos', () async {
      when(() => mockDatabaseService.saveTask(any())).thenAnswer((_) async => {});

      await taskCubit.addTask(
        title: 'Nueva Tarea',
        dayOfWeek: 2,
        priority: TaskPriority.alta,
      );

      expect(taskCubit.state.tasks.length, 1);
      expect(taskCubit.state.tasks.first.title, 'Nueva Tarea');
      verify(() => mockDatabaseService.saveTask(any())).called(1);
    });

    test('deleteTask elimina tarea del estado', () async {
      when(() => mockDatabaseService.getTasks()).thenReturn([testTask]);
      await taskCubit.loadTasks();

      when(() => mockDatabaseService.deleteTask(any())).thenAnswer((_) async => {});

      await taskCubit.deleteTask('1');

      expect(taskCubit.state.tasks.isEmpty, true);
      verify(() => mockDatabaseService.deleteTask('1')).called(1);
    });
  });
}
