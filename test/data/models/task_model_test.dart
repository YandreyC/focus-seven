import 'package:flutter_test/flutter_test.dart';
import 'package:focus_seven/core/constants/enums.dart';
import 'package:focus_seven/data/models/task_model.dart';

void main() {
  group('TaskModel', () {
    final testTask = TaskModel(
      id: '1',
      title: 'Tarea de prueba',
      dayOfWeek: 1,
      priority: TaskPriority.alta,
    );

    test('debe instanciarse correctamente', () {
      expect(testTask.id, '1');
      expect(testTask.title, 'Tarea de prueba');
      expect(testTask.dayOfWeek, 1);
      expect(testTask.priority, TaskPriority.alta);
      expect(testTask.isCompleted, false);
    });

    test('copyWith debe funcionar correctamente', () {
      final updatedTask = testTask.copyWith(isCompleted: true);
      expect(updatedTask.isCompleted, true);
      expect(updatedTask.title, testTask.title);
    });

    test('toJson debe devolver el mapa correcto', () {
      final json = testTask.toJson();
      expect(json['id'], '1');
      expect(json['priority'], TaskPriority.alta.index);
    });

    test('fromJson debe devolver el modelo correcto', () {
      final json = {
        'id': '2',
        'title': 'Otra tarea',
        'dayOfWeek': 2,
        'priority': TaskPriority.baja.index,
        'isCompleted': true,
      };
      final result = TaskModel.fromJson(json);
      expect(result.id, '2');
      expect(result.priority, TaskPriority.baja);
      expect(result.isCompleted, true);
    });
  });
}
