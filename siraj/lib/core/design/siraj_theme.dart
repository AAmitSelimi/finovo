import 'package:material_ui/material_ui.dart';

import 'siraj_tokens.dart';

/// Font families bundled in assets/fonts (all SIL Open Font License).
abstract final class SirajFonts {
  static const display = 'Cormorant';
  static const body = 'NunitoSans';
  static const quran = 'AmiriQuran';
  static const arabic = 'Amiri';
  static const arabicUi = 'NotoNaskhArabic';
  static const fallback = [arabicUi, arabic];
}

/// Variable fonts need an explicit `wght` axis value to render the weight.
TextStyle _font(String family, double size, FontWeight weight, Color color,
    {double? height, double letterSpacing = 0}) {
  return TextStyle(
    fontFamily: family,
    fontFamilyFallback: SirajFonts.fallback,
    fontSize: size,
    fontWeight: weight,
    fontVariations: [FontVariation('wght', weight.value.toDouble())],
    // Lining figures keep times and counters legible in the display serif.
    fontFeatures: const [FontFeature.liningFigures(), FontFeature.tabularFigures()],
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}

/// Style for Quran text: always the Uthmani-capable Amiri Quran font.
TextStyle quranTextStyle(SirajTokens t, double size) => TextStyle(
      fontFamily: SirajFonts.quran,
      fontFamilyFallback: const [SirajFonts.arabic],
      fontSize: size,
      height: 2.0,
      color: t.textPrimary,
    );

/// Style for other Arabic (dhikr, names).
TextStyle arabicTextStyle(SirajTokens t, double size, {Color? color}) => TextStyle(
      fontFamily: SirajFonts.arabic,
      fontSize: size,
      height: 1.7,
      color: color ?? t.textPrimary,
    );

TextTheme _textTheme(SirajTokens t) {
  final p = t.textPrimary;
  final s = t.textSecondary;
  return TextTheme(
    displayLarge: _font(SirajFonts.display, 52, FontWeight.w600, p, height: 1.05),
    displayMedium: _font(SirajFonts.display, 42, FontWeight.w600, p, height: 1.05),
    displaySmall: _font(SirajFonts.display, 34, FontWeight.w600, p, height: 1.1),
    headlineLarge: _font(SirajFonts.display, 30, FontWeight.w700, p, height: 1.15),
    headlineMedium: _font(SirajFonts.display, 26, FontWeight.w700, p, height: 1.15),
    headlineSmall: _font(SirajFonts.display, 23, FontWeight.w700, p, height: 1.2),
    titleLarge: _font(SirajFonts.body, 19, FontWeight.w700, p),
    titleMedium: _font(SirajFonts.body, 16, FontWeight.w700, p),
    titleSmall: _font(SirajFonts.body, 14, FontWeight.w700, p),
    bodyLarge: _font(SirajFonts.body, 16, FontWeight.w400, p, height: 1.45),
    bodyMedium: _font(SirajFonts.body, 14, FontWeight.w400, p, height: 1.45),
    bodySmall: _font(SirajFonts.body, 12.5, FontWeight.w400, s, height: 1.4),
    labelLarge: _font(SirajFonts.body, 14, FontWeight.w700, p),
    labelMedium: _font(SirajFonts.body, 12.5, FontWeight.w600, s),
    labelSmall: _font(SirajFonts.body, 11, FontWeight.w700, s, letterSpacing: 0.6),
  );
}

/// Builds a Material 3 [ThemeData] from SIRAJ tokens.
ThemeData buildSirajTheme(SirajTokens t) {
  final scheme = ColorScheme(
    brightness: t.brightness,
    primary: t.primary,
    onPrimary: t.onPrimary,
    primaryContainer: t.primarySoft,
    onPrimaryContainer: t.textPrimary,
    secondary: t.accent,
    onSecondary: t.onAccent,
    secondaryContainer: t.accentSoft,
    onSecondaryContainer: t.textPrimary,
    tertiary: t.gold,
    onTertiary: t.onPrimary,
    error: t.danger,
    onError: Colors.white,
    surface: t.isDark ? const Color(0xFF1A1C42) : t.surface,
    onSurface: t.textPrimary,
    onSurfaceVariant: t.textSecondary,
    surfaceContainerHighest: t.isDark ? const Color(0xFF26285A) : t.surfaceAlt,
    surfaceContainerHigh: t.isDark ? const Color(0xFF212352) : t.surfaceAlt,
    surfaceContainer: t.isDark ? const Color(0xFF1D1F4A) : t.surface,
    surfaceContainerLow: t.isDark ? const Color(0xFF1A1C42) : t.surface,
    outline: t.border,
    outlineVariant: t.border,
    shadow: t.shadow,
  );
  final text = _textTheme(t);
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    brightness: t.brightness,
    scaffoldBackgroundColor: t.background,
    fontFamily: SirajFonts.body,
    fontFamilyFallback: SirajFonts.fallback,
    textTheme: text,
    extensions: [t],
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      foregroundColor: t.textPrimary,
      centerTitle: false,
      titleTextStyle: text.headlineSmall,
    ),
    cardTheme: CardThemeData(
      color: t.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(SirajRadius.l),
        side: BorderSide(color: t.border),
      ),
    ),
    dividerTheme: DividerThemeData(color: t.border, thickness: 1, space: 1),
    listTileTheme: ListTileThemeData(
      iconColor: t.primary,
      textColor: t.textPrimary,
      titleTextStyle: text.titleMedium,
      subtitleTextStyle: text.bodySmall,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: t.primary,
        foregroundColor: t.onPrimary,
        textStyle: text.labelLarge,
        minimumSize: const Size(48, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(SirajRadius.m)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: t.primary,
        side: BorderSide(color: t.border),
        minimumSize: const Size(48, 48),
        textStyle: text.labelLarge,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(SirajRadius.m)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: t.primary, textStyle: text.labelLarge),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: t.surface,
      hintStyle: text.bodyMedium?.copyWith(color: t.textSecondary),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(SirajRadius.m),
        borderSide: BorderSide(color: t.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(SirajRadius.m),
        borderSide: BorderSide(color: t.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(SirajRadius.m),
        borderSide: BorderSide(color: t.primary, width: 1.5),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        side: WidgetStatePropertyAll(BorderSide(color: t.border)),
        backgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? t.primarySoft : Colors.transparent),
        foregroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? t.navOnSelected : t.textPrimary),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? t.onPrimary : t.textSecondary),
      trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? t.primary : t.progressTrack),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: t.primary,
      inactiveTrackColor: t.progressTrack,
      thumbColor: t.primary,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: text.headlineSmall,
      contentTextStyle: text.bodyMedium,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: t.isDark ? const Color(0xFF2B2D63) : t.textPrimary,
      contentTextStyle: text.bodyMedium?.copyWith(color: Colors.white),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(builders: {
      TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
      TargetPlatform.iOS: FadeForwardsPageTransitionsBuilder(),
    }),
  );
}
