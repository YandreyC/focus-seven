import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/database/database_service.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final DatabaseService _databaseService;

  ThemeCubit(this._databaseService) : super(ThemeMode.system) {
    _loadTheme();
  }

  void _loadTheme() {
    final mode = _databaseService.getThemeMode();
    switch (mode) {
      case 'light':
        emit(ThemeMode.light);
        break;
      case 'dark':
        emit(ThemeMode.dark);
        break;
      default:
        emit(ThemeMode.system);
    }
  }

  void toggleTheme() {
    final newMode = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(newMode);
    _databaseService.saveThemeMode(newMode.name);
  }
}
