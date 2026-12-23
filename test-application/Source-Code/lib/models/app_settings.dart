import 'package:flutter/material.dart';

enum AppThemePreference {
  system,
  light,
  dark;

  String get label => switch (this) {
        AppThemePreference.system => 'System',
        AppThemePreference.light => 'Light',
        AppThemePreference.dark => 'Dark',
      };

  ThemeMode toThemeMode() => switch (this) {
        AppThemePreference.system => ThemeMode.system,
        AppThemePreference.light => ThemeMode.light,
        AppThemePreference.dark => ThemeMode.dark,
      };

  static AppThemePreference fromName(String? value) {
    return AppThemePreference.values.firstWhere(
      (mode) => mode.name == value,
      orElse: () => AppThemePreference.system,
    );
  }
}

class AppSettings {
  const AppSettings({
    this.themeMode = AppThemePreference.system,
    this.defaultCadenceDays = 30,
    this.hasSeeded = false,
  });

  final AppThemePreference themeMode;
  final int defaultCadenceDays;
  final bool hasSeeded;

  AppSettings copyWith({
    AppThemePreference? themeMode,
    int? defaultCadenceDays,
    bool? hasSeeded,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      defaultCadenceDays: defaultCadenceDays ?? this.defaultCadenceDays,
      hasSeeded: hasSeeded ?? this.hasSeeded,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'themeMode': themeMode.name,
        'defaultCadenceDays': defaultCadenceDays,
        'hasSeeded': hasSeeded,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(
      themeMode: AppThemePreference.fromName(json['themeMode'] as String?),
      defaultCadenceDays: (json['defaultCadenceDays'] as num?)?.toInt() ?? 30,
      hasSeeded: json['hasSeeded'] as bool? ?? false,
    );
  }
}
