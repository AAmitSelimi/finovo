import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../content/content_widgets.dart';
import 'dua_memo.dart';
import '../content/learn_state.dart';

const _categoryIcons = <String, IconData>{
  'morning_evening': Icons.wb_twilight,
  'prayer': Icons.mosque_outlined,
  'sleep': Icons.bedtime_outlined,
  'food': Icons.restaurant_outlined,
  'travel': Icons.flight_takeoff,
  'home_mosque': Icons.home_outlined,
  'distress': Icons.healing_outlined,
  'forgiveness': Icons.spa_outlined,
  'family': Icons.family_restroom,
  'quran': Icons.menu_book_rounded,
};

/// Duas & Dhikr: 10 categories + favourites.
class DuasScreen extends ConsumerWidget {
  const DuasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.langCode;
    final t = context.siraj;
    final favCount = ref.watch(learnProvider).favoriteDuas.length;
    return SirajPage(
      title: l.duasTitle,
      showBack: true,
      children: [
        ContentGate(builder: (context, lib) {
          return Column(children: [
            SirajCard(
              onTap: () => context.push(Routes.duaCategory('favorites')),
              child: Row(children: [
                Icon(Icons.favorite, color: t.accent),
                const SizedBox(width: SirajSpace.m),
                Expanded(child: Text(l.favorites, style: Theme.of(context).textTheme.titleMedium)),
                SirajChip('$favCount'),
                const SizedBox(width: SirajSpace.s),
                const CircleChevron(),
              ]),
            ),
            const SizedBox(height: SirajSpace.s),
            DuaMemoCard(lib: lib, onOpen: () => context.push(Routes.duaMemo)),
            const SizedBox(height: SirajSpace.m),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: SirajSpace.s,
              crossAxisSpacing: SirajSpace.s,
              childAspectRatio: 1.35,
              children: [
                for (final (i, c) in lib.categories.indexed)
                  SirajCard(
                    onTap: () => context.push(Routes.duaCategory(c.id)),
                    color: t.tileBackgrounds[i % 4],
                    padding: const EdgeInsets.all(SirajSpace.m),
                    semanticLabel: c.name(lang),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Icon(_categoryIcons[c.id] ?? Icons.circle, color: t.tileForegrounds[i % 4]),
                      const Spacer(),
                      Text(c.name(lang), maxLines: 2, style: Theme.of(context).textTheme.titleSmall?.copyWith(color: t.tileForegrounds[i % 4])),
                      Text(l.duaCount(lib.duasIn(c.id).length), style: Theme.of(context).textTheme.labelSmall?.copyWith(color: t.tileForegrounds[i % 4])),
                    ]),
                  ),
              ],
            ),
            const SizedBox(height: SirajSpace.l),
            const ReviewNotice(),
          ]);
        }),
      ],
    );
  }
}

class DuaCategoryScreen extends ConsumerWidget {
  const DuaCategoryScreen({super.key, required this.categoryId});
  final String categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.langCode;
    final learn = ref.watch(learnProvider);
    return ContentGate(builder: (context, lib) {
      final isFav = categoryId == 'favorites';
      final duas = isFav ? [for (final d in lib.duas) if (learn.favoriteDuas.contains(d.id)) d] : lib.duasIn(categoryId);
      final title = isFav
          ? l.favorites
          : lib.categories.where((c) => c.id == categoryId).map((c) => c.name(lang)).firstOrNull ?? l.duasTitle;
      return SirajPage(
        title: title,
        showBack: true,
        actions: [
          IconButton(
            tooltip: l.beginnerMode,
            onPressed: () => ref.read(learnProvider.notifier).setBeginner(!learn.beginner),
            icon: Icon(learn.beginner ? Icons.school : Icons.school_outlined),
          ),
        ],
        children: [
          if (duas.isEmpty)
            InfoState(icon: Icons.favorite_border, title: l.noFavorites, body: l.noFavoritesBody)
          else
            for (final d in duas) ...[DuaCard(key: ValueKey(d.id), dua: d, lib: lib), const SizedBox(height: SirajSpace.m)],
        ],
      );
    });
  }
}
