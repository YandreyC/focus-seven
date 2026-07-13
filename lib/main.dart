import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'data/database/database_service.dart';
import 'business_logic/task_cubit.dart';
import 'business_logic/theme_cubit.dart';
import 'presentation/screens/weekly_view_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize persistence layer
  final databaseService = DatabaseService();
  await databaseService.init();

  runApp(Focus7App(databaseService: databaseService));
}

class Focus7App extends StatelessWidget {
  final DatabaseService databaseService;

  const Focus7App({super.key, required this.databaseService});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => TaskCubit(databaseService)..loadTasks(),
        ),
        BlocProvider(
          create: (context) => ThemeCubit(databaseService),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            title: 'Focus Seven',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            home: const WeeklyViewScreen(),
          );
        },
      ),
    );
  }
}
