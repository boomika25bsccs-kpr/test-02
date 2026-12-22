enum AppThemePreference { system, light, dark }

class AppSettings {
  const AppSettings({
    this.themeMode = AppThemePreference.system,
    this.defaultCadenceDays = 30,
    this.hasSeeded = false,
  });

  final AppThemePreference themeMode;
  final int defaultCadenceDays;
  final bool hasSeeded;
}
