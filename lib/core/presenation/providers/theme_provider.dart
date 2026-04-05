import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ToggleThemeCubit extends Cubit<ThemeMode> {
  ToggleThemeCubit() : super(ThemeMode.light);

  void toggleTheme() {
    emit(state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light);
  }
}

class FullThemeCubit extends Cubit<ThemeMode> {
  static const String _key = 'theme_mode';
  FullThemeCubit() : super(ThemeMode.light) {
    _loadTheme();
  }

  ThemeMode _fromString(String? s) => switch (s) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  String _toString(ThemeMode m) => switch (m) {
    ThemeMode.light => 'light',
    ThemeMode.dark => 'dark',
    ThemeMode.system => 'system',
  };

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final mode = _fromString(prefs.getString(_key));
    emit(mode);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(state);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, _toString(mode));
      emit(mode);
    } catch (e) {
      emit(state);
    }
  }
}
