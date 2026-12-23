import 'package:flutter/material.dart';

/// Semantic color tokens layered on top of Material 3 [ColorScheme].
@immutable
class NetworkColors extends ThemeExtension<NetworkColors> {
  const NetworkColors({
    required this.amber,
    required this.amberContainer,
    required this.overdue,
    required this.overdueContainer,
    required this.healthy,
    required this.healthyContainer,
    required this.info,
    required this.infoContainer,
  });

  final Color amber;
  final Color amberContainer;
  final Color overdue;
  final Color overdueContainer;
  final Color healthy;
  final Color healthyContainer;
  final Color info;
  final Color infoContainer;

  static const NetworkColors light = NetworkColors(
    amber: Color(0xFFB45309),
    amberContainer: Color(0xFFFEF3C7),
    overdue: Color(0xFFB91C1C),
    overdueContainer: Color(0xFFFEE2E2),
    healthy: Color(0xFF047857),
    healthyContainer: Color(0xFFD1FAE5),
    info: Color(0xFF0F766E),
    infoContainer: Color(0xFFCCFBF1),
  );

  static const NetworkColors dark = NetworkColors(
    amber: Color(0xFFFBBF24),
    amberContainer: Color(0xFF451A03),
    overdue: Color(0xFFF87171),
    overdueContainer: Color(0xFF450A0A),
    healthy: Color(0xFF34D399),
    healthyContainer: Color(0xFF064E3B),
    info: Color(0xFF5EEAD4),
    infoContainer: Color(0xFF134E4A),
  );

  static NetworkColors of(BuildContext context) {
    final ext = Theme.of(context).extension<NetworkColors>();
    if (ext != null) return ext;
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }

  @override
  NetworkColors copyWith({
    Color? amber,
    Color? amberContainer,
    Color? overdue,
    Color? overdueContainer,
    Color? healthy,
    Color? healthyContainer,
    Color? info,
    Color? infoContainer,
  }) {
    return NetworkColors(
      amber: amber ?? this.amber,
      amberContainer: amberContainer ?? this.amberContainer,
      overdue: overdue ?? this.overdue,
      overdueContainer: overdueContainer ?? this.overdueContainer,
      healthy: healthy ?? this.healthy,
      healthyContainer: healthyContainer ?? this.healthyContainer,
      info: info ?? this.info,
      infoContainer: infoContainer ?? this.infoContainer,
    );
  }

  @override
  NetworkColors lerp(covariant ThemeExtension<NetworkColors>? other, double t) {
    if (other is! NetworkColors) return this;
    return NetworkColors(
      amber: Color.lerp(amber, other.amber, t) ?? amber,
      amberContainer:
          Color.lerp(amberContainer, other.amberContainer, t) ?? amberContainer,
      overdue: Color.lerp(overdue, other.overdue, t) ?? overdue,
      overdueContainer: Color.lerp(overdueContainer, other.overdueContainer, t) ??
          overdueContainer,
      healthy: Color.lerp(healthy, other.healthy, t) ?? healthy,
      healthyContainer: Color.lerp(healthyContainer, other.healthyContainer, t) ??
          healthyContainer,
      info: Color.lerp(info, other.info, t) ?? info,
      infoContainer:
          Color.lerp(infoContainer, other.infoContainer, t) ?? infoContainer,
    );
  }
}

class AppTheme {
  const AppTheme._();

  static const Color seedColor = Color(0xFF0F766E);
  static const Color amberAccent = Color(0xFFD97706);
  static const Color overdueAccent = Color(0xFFDC2626);
  static const Color healthyAccent = Color(0xFF059669);

  static ThemeData light() => _build(
        brightness: Brightness.light,
        networkColors: NetworkColors.light,
        scaffoldBackground: const Color(0xFFF6F9F8),
      );

  static ThemeData dark() => _build(
        brightness: Brightness.dark,
        networkColors: NetworkColors.dark,
        scaffoldBackground: const Color(0xFF0B1413),
      );

  static ThemeData _build({
    required Brightness brightness,
    required NetworkColors networkColors,
    required Color scaffoldBackground,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
    );

    final cardShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(
        color: colorScheme.outlineVariant.withAlpha(110),
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      extensions: <ThemeExtension<dynamic>>[networkColors],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: scaffoldBackground,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          color: colorScheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colorScheme.surface,
        shape: cardShape,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 70,
        elevation: 2,
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
          (states) => TextStyle(
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
            color: states.contains(WidgetState.selected)
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerLowest,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.6),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        side: BorderSide(color: colorScheme.outlineVariant.withAlpha(110)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 44),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 44),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
