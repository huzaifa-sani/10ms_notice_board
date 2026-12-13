import 'package:material_ui/material_ui.dart';

/// Notice-board colours. Light and dark both come from the app theme.
class NoticePalette extends ThemeExtension<NoticePalette> {
  const NoticePalette({
    required this.page,
    required this.card,
    required this.ink,
    required this.muted,
    required this.brand,
    required this.wash,
    required this.onBrand,
    required this.danger,
    required this.line,
    required this.banner,
    required this.onBanner,
    required this.accent,
  });

  final Color page;
  final Color card;
  final Color ink;
  final Color muted;
  final Color brand;
  final Color wash;
  final Color onBrand;
  final Color danger;
  final Color line;
  final Color banner;
  final Color onBanner;
  final Color accent;

  static const light = NoticePalette(
    page: Color(0xFFF7FBFC),
    card: Color(0xFFFFFFFF),
    ink: Color(0xFF0F2530),
    muted: Color(0xFF5E7280),
    brand: Color(0xFF0891B2),
    wash: Color(0xFFE6F6FA),
    onBrand: Color(0xFFFFFFFF),
    danger: Color(0xFFE5484D),
    line: Color(0xFFD7E3E8),
    banner: Color(0xFF0F2530),
    onBanner: Color(0xFFFFFFFF),
    accent: Color(0xFFE39B2B),
  );

  static const dark = NoticePalette(
    page: Color(0xFF0B1920),
    card: Color(0xFF132833),
    ink: Color(0xFFE7F4F7),
    muted: Color(0xFF93A8B3),
    brand: Color(0xFF0891B2),
    wash: Color(0xFF163844),
    onBrand: Color(0xFFFFFFFF),
    danger: Color(0xFFE5484D),
    line: Color(0xFF1E3A46),
    banner: Color(0xFF0F2530),
    onBanner: Color(0xFFFFFFFF),
    accent: Color(0xFFE39B2B),
  );

  @override
  NoticePalette copyWith({
    Color? page,
    Color? card,
    Color? ink,
    Color? muted,
    Color? brand,
    Color? wash,
    Color? onBrand,
    Color? danger,
    Color? line,
    Color? banner,
    Color? onBanner,
    Color? accent,
  }) {
    return NoticePalette(
      page: page ?? this.page,
      card: card ?? this.card,
      ink: ink ?? this.ink,
      muted: muted ?? this.muted,
      brand: brand ?? this.brand,
      wash: wash ?? this.wash,
      onBrand: onBrand ?? this.onBrand,
      danger: danger ?? this.danger,
      line: line ?? this.line,
      banner: banner ?? this.banner,
      onBanner: onBanner ?? this.onBanner,
      accent: accent ?? this.accent,
    );
  }

  @override
  NoticePalette lerp(NoticePalette? other, double t) {
    if (other is! NoticePalette) return this;
    return NoticePalette(
      page: Color.lerp(page, other.page, t)!,
      card: Color.lerp(card, other.card, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      wash: Color.lerp(wash, other.wash, t)!,
      onBrand: Color.lerp(onBrand, other.onBrand, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      line: Color.lerp(line, other.line, t)!,
      banner: Color.lerp(banner, other.banner, t)!,
      onBanner: Color.lerp(onBanner, other.onBanner, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
    );
  }
}

extension NoticePaletteX on BuildContext {
  NoticePalette get noticePalette => Theme.of(this).extension<NoticePalette>()!;
}
