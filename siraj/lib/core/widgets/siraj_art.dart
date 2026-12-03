import 'package:material_ui/material_ui.dart';

import '../design/siraj_tokens.dart';

/// Illustration slots of the home dashboard. The images are cut from the
/// owner's three SIRAJ design references (design/references, built by
/// tool/build_design_art.py) and have soft transparent edges.
enum ArtSlot { header, branch, prayer, quran, ayah, duas }

String? artAsset(SirajThemeId id, ArtSlot slot) {
  final name = switch ((id, slot)) {
    (SirajThemeId.natural, ArtSlot.header) => 'natural_header',
    (SirajThemeId.natural, ArtSlot.prayer) => 'natural_mosque',
    (SirajThemeId.natural, ArtSlot.quran) => 'natural_quran',
    (SirajThemeId.night, ArtSlot.header) => 'night_header',
    (SirajThemeId.night, ArtSlot.quran) => 'night_quran',
    (SirajThemeId.night, ArtSlot.ayah) => 'night_lantern',
    (SirajThemeId.night, ArtSlot.duas) => 'night_tasbih',
    (SirajThemeId.heritage, ArtSlot.header) => 'heritage_header',
    (SirajThemeId.heritage, ArtSlot.branch) => 'heritage_branch',
    (SirajThemeId.heritage, ArtSlot.prayer) => 'heritage_lantern',
    (SirajThemeId.heritage, ArtSlot.quran) => 'heritage_quran',
    (SirajThemeId.heritage, ArtSlot.ayah) => 'heritage_tree',
    _ => null,
  };
  return name == null ? null : 'assets/images/art/$name.webp';
}

/// Decorative illustration for [slot] in the current theme (nothing if the
/// theme has none). Excluded from semantics.
class SirajArt extends StatelessWidget {
  const SirajArt(this.slot, {super.key, this.fit = BoxFit.cover, this.alignment = Alignment.center, this.opacity = 1});
  final ArtSlot slot;
  final BoxFit fit;
  final Alignment alignment;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final path = artAsset(context.siraj.id, slot);
    if (path == null) return const SizedBox.shrink();
    final img = Image.asset(path, fit: fit, alignment: alignment, excludeFromSemantics: true, gaplessPlayback: true,
        errorBuilder: (_, _, _) => const SizedBox.shrink());
    return opacity < 1 ? Opacity(opacity: opacity, child: img) : img;
  }
}
