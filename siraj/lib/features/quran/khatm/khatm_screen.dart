import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

import '../../../core/clock.dart';
import '../../../core/design/siraj_tokens.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/components.dart';
import '../../../core/widgets/text_input_dialog.dart';
import '../data/quran_repository.dart';
import '../data/quran_user_state.dart';
import '../domain/quran_models.dart';
import 'khatm_plan.dart';

/// Entry card on the Quran tab.
class KhatmCard extends ConsumerWidget {
  const KhatmCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final plan = ref.watch(khatmProvider);
    final today = ref.watch(todayProvider);
    final String sub;
    if (plan == null) {
      sub = l.khatmCardEmpty;
    } else if (plan.finished) {
      sub = l.khatmFinished;
    } else {
      final p = plan.today(today);
      sub = p.complete ? l.khatmTodayDone : l.khatmToday(p.fromPage, p.toPage);
    }
    return SirajCard(
      onTap: () => context.push(Routes.khatm),
      child: Row(children: [
        Icon(Icons.auto_stories_outlined, color: t.primary, size: 30),
        const SizedBox(width: SirajSpace.m),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.khatmTitle, style: Theme.of(context).textTheme.titleMedium),
            Text(sub, style: Theme.of(context).textTheme.bodySmall),
          ]),
        ),
        const CircleChevron(),
      ]),
    );
  }
}

class KhatmScreen extends ConsumerWidget {
  const KhatmScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final plan = ref.watch(khatmProvider);
    final today = ref.watch(todayProvider);
    final meta = ref.watch(quranMetaProvider).value;
    final ctl = ref.read(khatmProvider.notifier);
    final fmt = DateFormat.yMMMMd(context.langCode);

    if (plan == null) {
      return SirajPage(title: l.khatmTitle, showBack: true, children: [
        Text(l.khatmDesc, style: tt.bodyMedium),
        const SizedBox(height: SirajSpace.l),
        FilledButton.icon(
          onPressed: () => _startDialog(context, ref, today),
          icon: const Icon(Icons.flag_outlined),
          label: Text(l.khatmStart),
        ),
      ]);
    }

    final portion = plan.today(today);
    final lastRead = ref.watch(quranUserProvider).lastRead;
    final lastReadPage = meta == null || lastRead == null ? null : meta.pageOf(lastRead);
    final done = plan.pagesDone;

    void openPage(int page) {
      if (meta == null) return;
      final r = meta.pageStarts[page.clamp(1, QuranMeta.totalPages) - 1];
      context.push(Routes.surah(r.surah, ayah: r.ayah));
    }

    return SirajPage(
      title: l.khatmTitle,
      showBack: true,
      children: [
        SirajCard(
          color: t.heroBackground,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (plan.finished)
              Text(l.khatmFinished, style: tt.titleMedium?.copyWith(color: t.heroForeground))
            else ...[
              Text(
                portion.complete ? l.khatmTodayDone : l.khatmToday(portion.fromPage, portion.toPage),
                style: tt.titleLarge?.copyWith(color: t.heroForeground),
              ),
              if (!portion.complete)
                Text(l.khatmPages(portion.pages), style: tt.bodyMedium?.copyWith(color: t.heroForeground)),
            ],
            const SizedBox(height: SirajSpace.s),
            LinearProgressIndicator(
              value: done / QuranMeta.totalPages,
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
              color: t.heroChip,
              backgroundColor: t.heroForeground.withValues(alpha: 0.2),
            ),
            const SizedBox(height: 6),
            Text(
              '${l.khatmProgress(done, plan.daysLeft(today))} · ${l.khatmTargetDate}: ${fmt.format(plan.target)}',
              style: tt.bodySmall?.copyWith(color: t.heroForeground),
            ),
            if (!plan.finished) ...[
              const SizedBox(height: SirajSpace.m),
              Row(children: [
                Expanded(
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(backgroundColor: t.heroChip, foregroundColor: t.heroChipText),
                    onPressed: meta == null ? null : () => openPage(portion.complete ? done + 1 : (done + 1).clamp(portion.fromPage, portion.toPage)),
                    icon: const Icon(Icons.menu_book_outlined),
                    label: Text(l.khatmRead, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                ),
                const SizedBox(width: SirajSpace.s),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(foregroundColor: t.heroForeground, side: BorderSide(color: t.heroForeground)),
                    onPressed: portion.complete ? null : () => ctl.readUpTo(today, portion.toPage),
                    icon: const Icon(Icons.check),
                    label: Text(l.khatmMarkDone, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ]),
            ],
          ]),
        ),
        if (plan.overdue(today)) ...[
          const SizedBox(height: SirajSpace.s),
          Text(l.khatmOverdue, style: tt.bodySmall?.copyWith(color: t.danger)),
        ],
        const SizedBox(height: SirajSpace.m),
        SirajCard(
          padding: const EdgeInsets.symmetric(vertical: SirajSpace.s),
          child: Column(children: [
            if (lastReadPage != null && lastReadPage > done)
              ListTile(
                leading: const Icon(Icons.history),
                title: Text(l.khatmLastRead(lastReadPage)),
                onTap: () => ctl.readUpTo(today, lastReadPage),
              ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: Text(l.khatmReadUpTo),
              onTap: () async {
                final page = await _askPage(context, done);
                if (page != null) await ctl.readUpTo(today, page);
              },
            ),
            if (plan.progress.containsKey(_key(today)))
              ListTile(
                leading: const Icon(Icons.undo),
                title: Text(l.khatmUndo),
                onTap: () => ctl.undoToday(today),
              ),
            ListTile(
              leading: const Icon(Icons.event_outlined),
              title: Text(l.khatmNewDate),
              subtitle: Text(fmt.format(plan.target)),
              onTap: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: plan.target.isBefore(today) ? today : plan.target,
                  firstDate: today,
                  lastDate: DateTime(today.year + 5),
                );
                if (d != null) await ctl.start(today, d, alreadyRead: done);
              },
            ),
            ListTile(
              leading: Icon(Icons.close, color: t.danger),
              title: Text(l.khatmStop, style: TextStyle(color: t.danger)),
              onTap: ctl.stop,
            ),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.khatmDesc, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
      ],
    );
  }

  static String _key(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<int?> _askPage(BuildContext context, int current) {
    final l = context.l10n;
    return showTextInputDialog<int>(
      context,
      title: l.khatmReadUpTo,
      initial: current > 0 ? '$current' : '',
      label: l.khatmPageField,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      parse: (s) {
        final n = int.tryParse(s);
        return n != null && n >= 1 && n <= QuranMeta.totalPages ? n : null;
      },
    );
  }

  Future<void> _startDialog(BuildContext context, WidgetRef ref, DateTime today) async {
    final res = await showDialog<(DateTime, int)>(context: context, builder: (_) => _StartDialog(today: today));
    if (res != null) await ref.read(khatmProvider.notifier).start(today, res.$1, alreadyRead: res.$2);
  }
}

class _StartDialog extends StatefulWidget {
  const _StartDialog({required this.today});
  final DateTime today;
  @override
  State<_StartDialog> createState() => _StartDialogState();
}

class _StartDialogState extends State<_StartDialog> {
  late DateTime _target = widget.today.add(const Duration(days: 29));
  final _read = TextEditingController(text: '0');

  @override
  void dispose() {
    _read.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final read = int.tryParse(_read.text);
    final valid = read != null && read >= 0 && read < QuranMeta.totalPages;
    final days = _target.difference(widget.today).inDays + 1;
    final per = valid ? ((QuranMeta.totalPages - read) / days).ceil() : null;
    return AlertDialog(
      title: Text(l.khatmStart),
      content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Wrap(spacing: 6, runSpacing: 4, children: [
          for (final d in [7, 15, 30, 60, 365])
            ChoiceChip(
              label: Text(l.icsDaysValue(d)),
              selected: days == d,
              onSelected: (_) => setState(() => _target = widget.today.add(Duration(days: d - 1))),
            ),
        ]),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.event_outlined),
          title: Text(l.khatmTargetDate),
          subtitle: Text(DateFormat.yMMMMd(context.langCode).format(_target)),
          onTap: () async {
            final d = await showDatePicker(
              context: context,
              initialDate: _target,
              firstDate: widget.today,
              lastDate: DateTime(widget.today.year + 5),
            );
            if (d != null) setState(() => _target = d);
          },
        ),
        TextField(
          controller: _read,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(labelText: l.khatmAlreadyRead),
          onChanged: (_) => setState(() {}),
        ),
        if (per != null) ...[
          const SizedBox(height: SirajSpace.s),
          Text(l.khatmPerDay(per), style: Theme.of(context).textTheme.bodySmall),
        ],
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(onPressed: valid ? () => Navigator.pop(context, (_target, read)) : null, child: Text(l.khatmStart)),
      ],
    );
  }
}
