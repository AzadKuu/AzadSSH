import 'package:flutter/material.dart';
import 'package:flex_seed_scheme/flex_seed_scheme.dart';

/// 主题配置：种子配色 + 深色模式适配。
///
/// 复用 venera 的 flex_seed_scheme 方案，默认深色优先（用户偏好深色模式）。
/// 主色选用青蓝（终端/SSH 工具气质），辅色琥珀作强调。
class AppTheme {
  AppTheme._();

  /// 种子色。
  static const Color seedColor = Color(0xFF2E6FD6);
  static const Color secondarySeed = Color(0xFFE8A33D);
  static const Color tertiarySeed = Color(0xFF6E56CF);

  static ThemeData light() {
    final scheme = SeedColorScheme.fromSeeds(
      primaryKey: seedColor,
      secondaryKey: secondarySeed,
      tertiaryKey: tertiarySeed,
      brightness: Brightness.light,
      tones: FlexTones.vividBackground(Brightness.light),
    );
    return _build(scheme);
  }

  static ThemeData dark() {
    final scheme = SeedColorScheme.fromSeeds(
      primaryKey: seedColor,
      secondaryKey: secondarySeed,
      tertiaryKey: tertiarySeed,
      brightness: Brightness.dark,
      tones: FlexTones.vividBackground(Brightness.dark),
    );
    return _build(scheme);
  }

  static ThemeData _build(ColorScheme scheme) {
    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        selectedIconTheme: IconThemeData(color: scheme.primary),
        unselectedIconTheme: IconThemeData(color: scheme.onSurfaceVariant),
        selectedLabelTextStyle: TextStyle(color: scheme.primary),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHigh,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
