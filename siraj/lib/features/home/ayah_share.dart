import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/storage/prefs.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../quran/domain/quran_models.dart';

/// Background choices for the shared verse image.
enum ShareBackground {
  emerald(Color(0xFF1F4D33)),
  night(Color(0xFF1B1F4A)),
  violet(Color(0xFF3B2A6B)),
  olive(Color(0xFF5B6B34)),
  terracotta(Color(0xFFB4593A)),
  sand(Color(0xFFE9D9B8)),
  cream(Color(0xFFFBF6EC)),
  black(Color(0xFF111111));

  const ShareBackground(this.color);
  final Color color;

  bool get isDark => color.computeLuminance() < 0.4;
  Color get foreground => isDark ? const Color(0xFFFFF8E8) : const Color(0xFF2A2418);
  Color get accent => isDark ? const Color(0xFFE2C27A) : const Color(0xFF8A6A2A);

  String label(AppLocalizations l) => switch (this) {
    emerald => l.bgEmerald,
    night => l.bgNight,
    violet => l.bgViolet,
    olive => l.bgOlive,
    terracotta => l.bgTerracotta,
    sand => l.bgSand,
    cream => l.bgCream,
    black => l.bgBlack,
  };

  static ShareBackground fromName(String? name) =>
      ShareBackground.values.firstWhere((b) => b.name == name, orElse: () => ShareBackground.emerald);
}

/// The text that is shared: verbatim Arabic from the verified Quran asset,
/// the selected translation (if any) and the reference.
String ayahShareText({required String arabic, String? translation, required String reference}) =>
    [arabic, if (translation != null && translation.isNotEmpty) translation, reference, '— SIRAJ'].join('\n\n');

Future<void> showAyahShareSheet(BuildContext context, AyahRef ayah) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  // Above the floating navigation bar, so the share buttons are never covered.
  useRootNavigator: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => AyahShareSheet(ayah: ayah),
);

class AyahShareSheet extends ConsumerStatefulWidget {
  const AyahShareSheet({super.key, required this.ayah});
  final AyahRef ayah;

  @override
  ConsumerState<AyahShareSheet> createState() => _AyahShareSheetState();
}

class _AyahShareSheetState extends ConsumerState<AyahShareSheet> {
  final _boundary = GlobalKey();
  late ShareBackground _bg = ShareBackground.fromName(ref.read(sharedPrefsProvider).getString(PrefKeys.shareBackground));
  bool _busy = false;
  String? _error;

  void _pick(ShareBackground b) {
    setState(() => _bg = b);
    ref.read(sharedPrefsProvider).setString(PrefKeys.shareBackground, b.name);
  }

  Rect? _origin() {
    final box = context.findRenderObject() as RenderBox?;
    return box == null ? null : box.localToGlobal(Offset.zero) & box.size;
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on Exception catch (e) {
      if (mounted) _error = context.l10n.actionFailed('$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _shareImage(String text) => _run(() async {
    final boundary = _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 1080 / boundary.size.width);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    if (data == null) throw Exception('PNG');
    final name = 'siraj_ayah_${widget.ayah.surah}_${widget.ayah.ayah}.png';
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile.fromData(data.buffer.asUint8List(), mimeType: 'image/png', name: name)],
        fileNameOverrides: [name],
        text: text,
        sharePositionOrigin: _origin(),
        downloadFallbackEnabled: true,
      ),
    );
  });

  Future<void> _shareText(String text) => _run(() async {
    await SharePlus.instance.share(ShareParams(text: text, sharePositionOrigin: _origin()));
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final a = widget.ayah;
    final meta = ref.watch(quranMetaProvider).value;
    final arabicAll = ref.watch(quranArabicProvider).value;
    final lang = ref.watch(quranUserProvider).translationFor(context.langCode);
    final translationAll = lang == null ? null : ref.watch(quranTranslationProvider(lang)).value;
    if (meta == null || arabicAll == null) {
      return const SizedBox(height: 240, child: Center(child: CircularProgressIndicator()));
    }
    final arabic = arabicAll[a.surah - 1][a.ayah - 1];
    final translation = translationAll?[a.surah - 1][a.ayah - 1];
    final reference = l.surahRef(meta.surah(a.surah).transliteration, a.surah, a.ayah);
    final text = ayahShareText(arabic: arabic, translation: translation, reference: reference);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(SirajSpace.page, 0, SirajSpace.page, SirajSpace.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.shareAyah, style: tt.titleLarge),
          const SizedBox(height: SirajSpace.m),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: RepaintBoundary(
                key: _boundary,
                child: AyahShareImage(background: _bg, arabic: arabic, translation: translation, reference: reference, tokens: t),
              ),
            ),
          ),
          const SizedBox(height: SirajSpace.l),
          Text(l.backgroundColor, style: tt.titleSmall),
          const SizedBox(height: SirajSpace.s),
          Wrap(
            spacing: SirajSpace.s,
            runSpacing: SirajSpace.s,
            children: [
              for (final b in ShareBackground.values)
                Semantics(
                  button: true,
                  selected: b == _bg,
                  label: b.label(l),
                  child: Tooltip(
                    message: b.label(l),
                    child: InkResponse(
                      onTap: () => _pick(b),
                      radius: 26,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: b.color,
                          shape: BoxShape.circle,
                          border: Border.all(color: b == _bg ? t.primary : t.border, width: b == _bg ? 3 : 1),
                        ),
                        child: b == _bg ? Icon(Icons.check, color: b.foreground, size: 20) : null,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          if (_error != null) ...[
            const SizedBox(height: SirajSpace.m),
            Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ],
          const SizedBox(height: SirajSpace.l),
          FilledButton.icon(
            onPressed: _busy ? null : () => _shareImage(text),
            icon: const Icon(Icons.image_outlined),
            label: Text(l.shareAsImage),
          ),
          const SizedBox(height: SirajSpace.s),
          OutlinedButton.icon(
            onPressed: _busy ? null : () => _shareText(text),
            icon: const Icon(Icons.short_text),
            label: Text(l.shareAsText),
          ),
        ],
      ),
    );
  }
}

/// Square card rendered into the shared PNG.
class AyahShareImage extends StatelessWidget {
  const AyahShareImage({
    super.key,
    required this.background,
    required this.arabic,
    required this.translation,
    required this.reference,
    required this.tokens,
  });
  final ShareBackground background;
  final String arabic;
  final String? translation;
  final String reference;
  final SirajTokens tokens;

  @override
  Widget build(BuildContext context) {
    final fg = background.foreground;
    final accent = background.accent;
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(color: background.color, borderRadius: BorderRadius.circular(SirajRadius.m)),
        padding: const EdgeInsets.all(SirajSpace.l),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: accent.withValues(alpha: 0.6), width: 1.2),
            borderRadius: BorderRadius.circular(SirajRadius.s),
          ),
          padding: const EdgeInsets.symmetric(horizontal: SirajSpace.l, vertical: SirajSpace.m),
          child: Column(
            children: [
              Icon(Icons.auto_awesome, size: 16, color: accent),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                    width: 260,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          arabic,
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                          style: quranTextStyle(tokens, arabic.length > 90 ? 24 : 32).copyWith(color: fg),
                        ),
                        if (translation != null && translation!.isNotEmpty) ...[
                          const SizedBox(height: SirajSpace.s),
                          Text(
                            translation!,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontFamily: SirajFonts.display, fontSize: 17, height: 1.35, color: fg),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              Text(
                reference,
                style: TextStyle(fontFamily: SirajFonts.body, fontSize: 11, fontWeight: FontWeight.w700, color: accent),
              ),
              const SizedBox(height: 2),
              Text(
                'SIRAJ',
                style: TextStyle(fontFamily: SirajFonts.display, fontSize: 12, letterSpacing: 3, color: fg.withValues(alpha: 0.75)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
