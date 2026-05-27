import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

// State
class ThemeState extends Equatable {
  final bool isDarkMode;
  
  const ThemeState({required this.isDarkMode});
  
  @override
  List<Object> get props => [isDarkMode];
}

// Cubit
class ThemeCubit extends Cubit<ThemeState> {
  static const String _themeKey = 'theme_mode';
  final SharedPreferences _prefs;
  
  ThemeCubit(this._prefs) : super(ThemeState(isDarkMode: _prefs.getBool('theme_mode') ?? false));
  
  Future<void> toggleTheme() async {
    final newValue = !state.isDarkMode;
    await _prefs.setBool(_themeKey, newValue);
    emit(ThemeState(isDarkMode: newValue));
  }
  
  Future<void> setTheme(bool isDark) async {
    await _prefs.setBool(_themeKey, isDark);
    emit(ThemeState(isDarkMode: isDark));
  }
}