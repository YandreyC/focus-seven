import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:focus_seven/presentation/widgets/add_task_form.dart';
import 'package:focus_seven/business_logic/task_cubit.dart';
import 'package:focus_seven/business_logic/task_state.dart';
import 'package:focus_seven/core/constants/enums.dart';

class MockTaskCubit extends Mock implements TaskCubit {}

void main() {
  late MockTaskCubit mockTaskCubit;

  setUpAll(() {
    registerFallbackValue(TaskPriority.media);
  });

  setUp(() {
    mockTaskCubit = MockTaskCubit();
    when(() => mockTaskCubit.state).thenReturn(const TaskState());
    when(() => mockTaskCubit.stream).thenAnswer((_) => const Stream.empty());
    when(() => mockTaskCubit.close()).thenAnswer((_) async => {});
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: Scaffold(
        body: BlocProvider<TaskCubit>.value(
          value: mockTaskCubit,
          child: const AddTaskForm(),
        ),
      ),
    );
  }

  testWidgets('AddTaskForm valida título vacío', (WidgetTester tester) async {
    // Aumentamos el tamaño de la vista para que el botón sea cliqueable
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(createWidgetUnderTest());

    await tester.tap(find.text('AÑADIR TAREA'));
    await tester.pump();

    expect(find.text('Por favor ingresa un título'), findsOneWidget);

    addTearDown(tester.view.resetPhysicalSize);
  });

  testWidgets('AddTaskForm llama a addTask al enviar', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;

    when(() => mockTaskCubit.addTask(
          title: any(named: 'title'),
          dayOfWeek: any(named: 'dayOfWeek'),
          priority: any(named: 'priority'),
          description: any(named: 'description'),
          startHour: any(named: 'startHour'),
          startMinute: any(named: 'startMinute'),
          endHour: any(named: 'endHour'),
          endMinute: any(named: 'endMinute'),
        )).thenAnswer((_) async => {});

    await tester.pumpWidget(createWidgetUnderTest());

    final titleField = find.ancestor(
      of: find.text('Título de la tarea'),
      matching: find.byType(TextFormField),
    );

    await tester.enterText(titleField, 'Nueva Tarea Test');
    await tester.tap(find.text('AÑADIR TAREA'));
    await tester.pump();

    verify(() => mockTaskCubit.addTask(
          title: 'Nueva Tarea Test',
          dayOfWeek: any(named: 'dayOfWeek'),
          priority: any(named: 'priority'),
          description: any(named: 'description'),
          startHour: any(named: 'startHour'),
          startMinute: any(named: 'startMinute'),
          endHour: any(named: 'endHour'),
          endMinute: any(named: 'endMinute'),
        )).called(1);

    addTearDown(tester.view.resetPhysicalSize);
  });
}
