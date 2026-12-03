import 'package:material_ui/material_ui.dart';

/// The three permanent SIRAJ design themes.
enum SirajThemeId { natural, night, heritage }

/// Spacing scale shared by every theme.
abstract final class SirajSpace {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 12;
  static const double l = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double page = 20;
}

/// Corner radii shared by every theme.
abstract final class SirajRadius {
  static const double s = 12;
  static const double m = 18;
  static const double l = 24;
  static const double pill = 999;
}

/// Centralized design tokens. Every screen reads colours from here (via
/// `context.siraj`), never from hard-coded values, so all features work
/// identically in all three themes.
@immutable
class SirajTokens extends ThemeExtension<SirajTokens> {
  const SirajTokens({
    required this.id,
    required this.brightness,
    required this.background,
    required this.backgroundTop,
    required this.surface,
    required this.surfaceAlt,
    required this.border,
    required this.primary,
    required this.onPrimary,
    required this.primarySoft,
    required this.accent,
    required this.onAccent,
    required this.accentSoft,
    required this.gold,
    required this.textPrimary,
    required this.textSecondary,
    required this.heroBackground,
    required this.heroForeground,
    required this.heroMuted,
    required this.heroChip,
    required this.heroChipText,
    required this.pattern,
    required this.shadow,
    required this.navBackground,
    required this.navSelected,
    required this.navOnSelected,
    required this.navUnselected,
    required this.progressTrack,
    required this.progressFill,
    required this.danger,
    required this.tileBackgrounds,
    required this.tileForegrounds,
    required this.glass,
  });

  final SirajThemeId id;
  final Brightness brightness;
  final Color background;
  final Color backgroundTop;
  final Color surface;
  final Color surfaceAlt;
  final Color border;
  final Color primary;
  final Color onPrimary;
  final Color primarySoft;
  final Color accent;
  final Color onAccent;
  final Color accentSoft;
  final Color gold;
  final Color textPrimary;
  final Color textSecondary;
  final Color heroBackground;
  final Color heroForeground;
  final Color heroMuted;
  final Color heroChip;
  final Color heroChipText;
  final Color pattern;
  final Color shadow;
  final Color navBackground;
  final Color navSelected;
  final Color navOnSelected;
  final Color navUnselected;
  final Color progressTrack;
  final Color progressFill;
  final Color danger;

  /// Four background/foreground pairs for shortcut tiles.
  final List<Color> tileBackgrounds;
  final List<Color> tileForegrounds;

  /// Whether cards use translucent "glass" surfaces (Night theme).
  final bool glass;

  bool get isDark => brightness == Brightness.dark;

  static SirajTokens of(SirajThemeId id) => switch (id) {
        SirajThemeId.natural => natural,
        SirajThemeId.night => night,
        SirajThemeId.heritage => heritage,
      };

  /// NATURAL (default): ivory & cream, sage green, terracotta accents.
  static const natural = SirajTokens(
    id: SirajThemeId.natural,
    brightness: Brightness.light,
    background: Color(0xFFF7F2EA),
    backgroundTop: Color(0xFFFBF7F0),
    surface: Color(0xFFFFFCF7),
    surfaceAlt: Color(0xFFF2EBDF),
    border: Color(0xFFE9DFCF),
    primary: Color(0xFF5F7A5C),
    onPrimary: Color(0xFFFFFFFF),
    primarySoft: Color(0xFFE6ECDF),
    accent: Color(0xFFC0714F),
    onAccent: Color(0xFFFFFFFF),
    accentSoft: Color(0xFFF8E6DA),
    gold: Color(0xFFC6A56B),
    textPrimary: Color(0xFF26352A),
    textSecondary: Color(0xFF6B6A5E),
    heroBackground: Color(0xFFFFFCF7),
    heroForeground: Color(0xFF26352A),
    heroMuted: Color(0xFF6B6A5E),
    heroChip: Color(0xFFCD8462),
    heroChipText: Color(0xFFFFFFFF),
    pattern: Color(0xFFD9C6A4),
    shadow: Color(0x1A5B4A2E),
    navBackground: Color(0xFFFFFCF7),
    navSelected: Color(0xFFDDE5D5),
    navOnSelected: Color(0xFF3F5A3E),
    navUnselected: Color(0xFF4A4A40),
    progressTrack: Color(0xFFE7E2D8),
    progressFill: Color(0xFF5F7A5C),
    danger: Color(0xFFB3412F),
    tileBackgrounds: [Color(0xFFE6ECDF), Color(0xFFF8E6DA), Color(0xFFE6ECDF), Color(0xFFF8E6DA)],
    tileForegrounds: [Color(0xFF3F5A3E), Color(0xFFA85A3A), Color(0xFF3F5A3E), Color(0xFFA85A3A)],
    glass: false,
  );

  /// NIGHT: deep navy, purple & lavender, silver details, subtle glass.
  static const night = SirajTokens(
    id: SirajThemeId.night,
    brightness: Brightness.dark,
    background: Color(0xFF0E1030),
    backgroundTop: Color(0xFF1C1A4D),
    surface: Color(0x1FFFFFFF),
    surfaceAlt: Color(0x14FFFFFF),
    border: Color(0x29FFFFFF),
    primary: Color(0xFFB7A3F0),
    onPrimary: Color(0xFF1A1640),
    primarySoft: Color(0x33B7A3F0),
    accent: Color(0xFFCDBBFF),
    onAccent: Color(0xFF1A1640),
    accentSoft: Color(0x2ECDBBFF),
    gold: Color(0xFFD4D6E4),
    textPrimary: Color(0xFFF1EEFA),
    textSecondary: Color(0xFFB2AECB),
    heroBackground: Color(0x24FFFFFF),
    heroForeground: Color(0xFFF1EEFA),
    heroMuted: Color(0xFFB2AECB),
    heroChip: Color(0xFFB7A3F0),
    heroChipText: Color(0xFF1A1640),
    pattern: Color(0xFF6E64B8),
    shadow: Color(0x66000000),
    navBackground: Color(0xE6181A44),
    navSelected: Color(0x33B7A3F0),
    navOnSelected: Color(0xFFCDBBFF),
    navUnselected: Color(0xFFC8C5DD),
    progressTrack: Color(0x26FFFFFF),
    progressFill: Color(0xFFB7A3F0),
    danger: Color(0xFFFF8A80),
    tileBackgrounds: [Color(0x1FFFFFFF), Color(0x1FFFFFFF), Color(0x1FFFFFFF), Color(0x1FFFFFFF)],
    tileForegrounds: [Color(0xFFCDBBFF), Color(0xFFCDBBFF), Color(0xFFCDBBFF), Color(0xFFCDBBFF)],
    glass: true,
  );

  /// HERITAGE: sand & beige, olive green, earth brown, muted gold.
  static const heritage = SirajTokens(
    id: SirajThemeId.heritage,
    brightness: Brightness.light,
    background: Color(0xFFEFE4D0),
    backgroundTop: Color(0xFFF5ECDC),
    surface: Color(0xFFF8F0E2),
    surfaceAlt: Color(0xFFEADBC0),
    border: Color(0xFFDCC9A6),
    primary: Color(0xFF55683A),
    onPrimary: Color(0xFFFFFFFF),
    primarySoft: Color(0xFFDCE0C6),
    accent: Color(0xFF8E4A30),
    onAccent: Color(0xFFFFFFFF),
    accentSoft: Color(0xFFEBD3C2),
    gold: Color(0xFFAE8A3E),
    textPrimary: Color(0xFF3A2A1C),
    textSecondary: Color(0xFF6D5A44),
    heroBackground: Color(0xFF55683A),
    heroForeground: Color(0xFFFBF5E8),
    heroMuted: Color(0xFFDCE0C6),
    heroChip: Color(0xFFF5ECDA),
    heroChipText: Color(0xFF3F4F28),
    pattern: Color(0xFFBFA171),
    shadow: Color(0x24503A1E),
    navBackground: Color(0xFFF6EEDF),
    navSelected: Color(0xFF55683A),
    navOnSelected: Color(0xFFFFFFFF),
    navUnselected: Color(0xFF5A3D27),
    progressTrack: Color(0xFFE2D5BC),
    progressFill: Color(0xFF55683A),
    danger: Color(0xFF9E3322),
    tileBackgrounds: [Color(0xFF55683A), Color(0xFF8E4A30), Color(0xFFF8F0E2), Color(0xFF55683A)],
    tileForegrounds: [Color(0xFFFFFFFF), Color(0xFFFFFFFF), Color(0xFF5A3D27), Color(0xFFFFFFFF)],
    glass: false,
  );

  @override
  SirajTokens copyWith() => this;

  @override
  SirajTokens lerp(covariant SirajTokens? other, double t) {
    if (other == null) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return SirajTokens(
      id: t < 0.5 ? id : other.id,
      brightness: t < 0.5 ? brightness : other.brightness,
      background: c(background, other.background),
      backgroundTop: c(backgroundTop, other.backgroundTop),
      surface: c(surface, other.surface),
      surfaceAlt: c(surfaceAlt, other.surfaceAlt),
      border: c(border, other.border),
      primary: c(primary, other.primary),
      onPrimary: c(onPrimary, other.onPrimary),
      primarySoft: c(primarySoft, other.primarySoft),
      accent: c(accent, other.accent),
      onAccent: c(onAccent, other.onAccent),
      accentSoft: c(accentSoft, other.accentSoft),
      gold: c(gold, other.gold),
      textPrimary: c(textPrimary, other.textPrimary),
      textSecondary: c(textSecondary, other.textSecondary),
      heroBackground: c(heroBackground, other.heroBackground),
      heroForeground: c(heroForeground, other.heroForeground),
      heroMuted: c(heroMuted, other.heroMuted),
      heroChip: c(heroChip, other.heroChip),
      heroChipText: c(heroChipText, other.heroChipText),
      pattern: c(pattern, other.pattern),
      shadow: c(shadow, other.shadow),
      navBackground: c(navBackground, other.navBackground),
      navSelected: c(navSelected, other.navSelected),
      navOnSelected: c(navOnSelected, other.navOnSelected),
      navUnselected: c(navUnselected, other.navUnselected),
      progressTrack: c(progressTrack, other.progressTrack),
      progressFill: c(progressFill, other.progressFill),
      danger: c(danger, other.danger),
      tileBackgrounds: [
        for (var i = 0; i < 4; i++) c(tileBackgrounds[i], other.tileBackgrounds[i])
      ],
      tileForegrounds: [
        for (var i = 0; i < 4; i++) c(tileForegrounds[i], other.tileForegrounds[i])
      ],
      glass: t < 0.5 ? glass : other.glass,
    );
  }
}

extension SirajTokensContext on BuildContext {
  SirajTokens get siraj => Theme.of(this).extension<SirajTokens>()!;
}
