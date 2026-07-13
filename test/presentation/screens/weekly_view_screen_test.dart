import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:focus_seven/presentation/screens/weekly_view_screen.dart';
import 'package:focus_seven/business_logic/task_cubit.dart';
import 'package:focus_seven/business_logic/task_state.dart';
import 'package:focus_seven/business_logic/theme_cubit.dart';

class MockTaskCubit extends Mock implements TaskCubit {}
class MockThemeCubit extends Mock implements ThemeCubit {}

void main() {
  late MockTaskCubit mockTaskCubit;
  late MockThemeCubit mockThemeCubit;

  setUp(() {
    mockTaskCubit = MockTaskCubit();
    mockThemeCubit = MockThemeCubit();
    
    when(() => mockThemeCubit.state).thenReturn(ThemeMode.light);
    when(() => mockThemeCubit.stream).thenAnswer((_) => const Stream.empty());
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: MultiBlocProvider(
        providers: [
          BlocProvider<TaskCubit>.value(value: mockTaskCubit),
          BlocProvider<ThemeCubit>.value(value: mockThemeCubit),
        ],
        child: const WeeklyViewScreen(),
      ),
    );
  }

  testWidgets('WeeklyViewScreen displays days', (WidgetTester tester) async {
    when(() => mockTaskCubit.state).thenReturn(const TaskState(status: TaskStatus.success));
    when(() => mockTaskCubit.stream).thenAnswer((_) => const Stream.empty());

    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pump();

    expect(find.text('LUNES'), findsOneWidget);
    expect(find.text('MARTES'), findsOneWidget);
    expect(find.text('MIÉRCOLES'), findsOneWidget);
    expect(find.text('JUEVES'), findsOneWidget);
    expect(find.text('VIERNES'), findsOneWidget);
    expect(find.text('SÁBADO'), findsOneWidget);
    expect(find.text('DOMINGO'), findsOneWidget);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });
}
