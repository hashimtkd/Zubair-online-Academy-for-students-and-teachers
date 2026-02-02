import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Events
abstract class ThemeEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class ToggleThemeEvent extends ThemeEvent {
  final bool isDark;
  ToggleThemeEvent(this.isDark);
  @override
  List<Object> get props => [isDark];
}

class LoadThemeEvent extends ThemeEvent {}

class ToggleLargeTextEvent extends ThemeEvent {
  final bool useLargeText;
  ToggleLargeTextEvent(this.useLargeText);
  @override
  List<Object> get props => [useLargeText];
}

// State
class ThemeState extends Equatable {
  final ThemeMode themeMode;
  final bool useLargeText;
  const ThemeState(this.themeMode, {this.useLargeText = false});
  @override
  List<Object> get props => [themeMode, useLargeText];
}

// BLoC
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  static const String _themeKey = 'theme_mode';
  static const String _largeTextKey = 'large_text';

  ThemeBloc() : super(const ThemeState(ThemeMode.system)) {
    on<LoadThemeEvent>(_onLoadTheme);
    on<ToggleThemeEvent>(_onToggleTheme);
    on<ToggleLargeTextEvent>(_onToggleLargeText);
  }

  void _onLoadTheme(LoadThemeEvent event, Emitter<ThemeState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey);
    final useLargeText = prefs.getBool(_largeTextKey) ?? false;
    
    ThemeMode mode = ThemeMode.system;
    if (isDark != null) {
      mode = isDark ? ThemeMode.dark : ThemeMode.light;
    }
    emit(ThemeState(mode, useLargeText: useLargeText));
  }

  void _onToggleTheme(ToggleThemeEvent event, Emitter<ThemeState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, event.isDark);
    emit(ThemeState(event.isDark ? ThemeMode.dark : ThemeMode.light, useLargeText: state.useLargeText));
  }

  void _onToggleLargeText(ToggleLargeTextEvent event, Emitter<ThemeState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_largeTextKey, event.useLargeText);
    emit(ThemeState(state.themeMode, useLargeText: event.useLargeText));
  }
}
