import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focus_seven/core/theme/app_theme.dart';
import 'package:focus_seven/core/theme/app_colors.dart';

void main() {
  test('Dark theme should have correct background color', () {
    final theme = AppTheme.darkTheme;
    expect(theme.brightness, Brightness.dark);
    expect(theme.scaffoldBackgroundColor, AppColors.backgroundDark);
  });

  test('Light theme should have correct background color', () {
    final theme = AppTheme.lightTheme;
    expect(theme.brightness, Brightness.light);
    expect(theme.scaffoldBackgroundColor, AppColors.background);
  });
}
