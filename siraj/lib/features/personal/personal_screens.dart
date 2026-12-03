import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../../core/widgets/text_input_dialog.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../quran/domain/quran_models.dart';
import 'personal_records.dart';

const currencies = ['EUR', 'CHF', 'USD', 'GBP', 'TRY', 'ALL', 'MKD', 'SAR', 'AED'];

String formatMoney(BuildContext context, double amount, String currency) {
  try {
    return NumberFormat.simpleCurrency(locale: context.langCode, name: currency).format(amount);
  } on Object {
    return '${amount.toStringAsFixed(2)} $currency';
  }
}

String _totals(BuildContext context, Map<String, double> m) =>
    m.isEmpty ? formatMoney(context, 0, 'EUR') : [for (final e in m.entries) formatMoney(context, e.value, e.key)].join(' · ');

double? parseAmount(String s) {
  final v = double.tryParse(s.trim().replaceAll(' ', '').replaceAll(',', '.'));
  return v == null || v <= 0 || v.isNaN || v.isInfinite ? null : v;
}

Future<T?> _pushEditor<T>(BuildContext context, Widget page) =>
    Navigator.of(context, rootNavigator: true).push<T>(MaterialPageRoute(fullscreenDialog: true, builder: (_) => page));

Widget _privacyRow(BuildContext context, String text) {
  final t = context.siraj;
  return Row(children: [
    Icon(Icons.lock_outline, size: 18, color: t.textSecondary),
    const SizedBox(width: SirajSpace.s),
    Expanded(child: Text(text, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: t.textSecondary))),
  ]);
}

// ===================================================================== journal

class JournalScreen extends ConsumerWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final entries = ref.watch(journalProvider);
    final fmt = DateFormat.yMMMMEEEEd(context.langCode);
    return SirajPage(
      title: l.journalTitle,
      showBack: true,
      children: [
        _privacyRow(context, l.journalDesc),
        const SizedBox(height: SirajSpace.m),
        FilledButton.icon(
          onPressed: () => _pushEditor<void>(context, const JournalEditor()),
          icon: const Icon(Icons.edit_note),
          label: Text(l.journalNew),
        ),
        const SizedBox(height: SirajSpace.m),
        if (entries.isEmpty) SirajCard(child: InfoState(icon: Icons.book_outlined, title: l.journalEmpty)),
        for (final e in entries)
          Padding(
            padding: const EdgeInsets.only(bottom: SirajSpace.s),
            child: SirajCard(
              onTap: () => _pushEditor<void>(context, JournalEditor(entry: e)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(fmt.format(e.at), style: tt.labelMedium?.copyWith(color: t.textSecondary))),
                  if (e.ayah != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: t.primarySoft, borderRadius: BorderRadius.circular(SirajRadius.pill)),
                      child: Text(e.ayah!.key, style: tt.labelSmall?.copyWith(color: t.navOnSelected)),
                    ),
                ]),
                const SizedBox(height: 4),
                Text(e.text, maxLines: 4, overflow: TextOverflow.ellipsis, style: tt.bodyMedium),
              ]),
            ),
          ),
      ],
    );
  }
}

class JournalEditor extends ConsumerStatefulWidget {
  const JournalEditor({super.key, this.entry});
  final JournalEntry? entry;
  @override
  ConsumerState<JournalEditor> createState() => _JournalEditorState();
}

class _JournalEditorState extends ConsumerState<JournalEditor> {
  late final _c = TextEditingController(text: widget.entry?.text ?? '');
  late bool _link = widget.entry?.ayah != null;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final now = ref.watch(clockProvider)();
    final ayah = widget.entry?.ayah ?? ayahOfTheDay(DateTime(now.year, now.month, now.day));
    final arabic = ref.watch(quranArabicProvider).value;
    final lang = ref.watch(quranUserProvider).translationFor(context.langCode);
    final translation = lang == null ? null : ref.watch(quranTranslationProvider(lang)).value;
    final ctl = ref.read(journalProvider.notifier);

    Future<void> save() async {
      final e = widget.entry;
      await ctl.put(JournalEntry(
        id: e?.id ?? newRecordId(now),
        at: e?.at ?? now,
        text: _c.text,
        ayah: _link ? ayah : null,
      ));
      if (context.mounted) Navigator.pop(context);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.entry == null ? l.journalNew : l.edit),
        actions: [
          if (widget.entry != null)
            IconButton(
              tooltip: l.delete,
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(l.journalDeleteConfirm),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
                      FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.delete)),
                    ],
                  ),
                );
                if (ok == true) {
                  await ctl.remove(widget.entry!.id);
                  if (context.mounted) Navigator.pop(context);
                }
              },
            ),
          TextButton(onPressed: save, child: Text(l.save)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(SirajSpace.page),
        children: [
          SirajCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(l.journalPrompt, style: tt.labelLarge),
              const SizedBox(height: SirajSpace.s),
              if (arabic != null)
                Text(
                  arabic[ayah.surah - 1][ayah.ayah - 1],
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                  style: quranTextStyle(t, 22),
                ),
              if (translation != null) Text(translation[ayah.surah - 1][ayah.ayah - 1], style: tt.bodySmall),
              Text('(${ayah.key})', style: tt.labelSmall?.copyWith(color: t.textSecondary)),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _link,
                onChanged: (v) => setState(() => _link = v ?? false),
                title: Text(l.journalLinkAyah),
              ),
            ]),
          ),
          const SizedBox(height: SirajSpace.m),
          TextField(
            controller: _c,
            autofocus: widget.entry == null,
            minLines: 8,
            maxLines: null,
            maxLength: 10000,
            decoration: InputDecoration(hintText: l.journalHint, border: const OutlineInputBorder()),
          ),
          _privacyRow(context, l.journalDesc),
        ],
      ),
    );
  }
}

// ===================================================================== debts

class DebtsScreen extends ConsumerWidget {
  const DebtsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final debts = ref.watch(debtsProvider);
    final today = ref.watch(todayProvider);
    final open = debts.where((d) => d.status == DebtStatus.open).toList()
      ..sort((a, b) => (a.due ?? DateTime(9999)).compareTo(b.due ?? DateTime(9999)));
    final closed = debts.where((d) => d.status != DebtStatus.open).toList()..sort((a, b) => b.date.compareTo(a.date));

    Widget section(bool toMe) {
      final list = open.where((d) => d.owedToMe == toMe).toList();
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        SectionHeader(toMe ? l.debtOwedToMe : l.debtIOwe, icon: toMe ? Icons.call_received : Icons.call_made),
        Text(l.debtsOpenTotal(_totals(context, openTotals(debts, owedToMe: toMe))), style: tt.bodyMedium),
        const SizedBox(height: SirajSpace.s),
        if (list.isEmpty) Text(l.debtsEmpty, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
        for (final d in list) _DebtTile(debt: d, today: today),
        const SizedBox(height: SirajSpace.l),
      ]);
    }

    return SirajPage(
      title: l.debtsTitle,
      showBack: true,
      children: [
        _privacyRow(context, l.debtsDesc),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton.icon(
            onPressed: () => context.push(Routes.surah(2, ayah: 282)),
            icon: const Icon(Icons.menu_book_outlined),
            label: Text(l.debtsReadAyah),
          ),
        ),
        FilledButton.icon(
          onPressed: () => _pushEditor<void>(context, const DebtEditor()),
          icon: const Icon(Icons.add),
          label: Text(l.debtAdd),
        ),
        const SizedBox(height: SirajSpace.l),
        section(true),
        section(false),
        if (closed.isNotEmpty) ...[
          SectionHeader(l.debtsClosed, icon: Icons.task_alt),
          const SizedBox(height: SirajSpace.s),
          for (final d in closed) _DebtTile(debt: d, today: today),
        ],
      ],
    );
  }
}

class _DebtTile extends ConsumerWidget {
  const _DebtTile({required this.debt, required this.today});
  final Debt debt;
  final DateTime today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final d = debt;
    final fmt = DateFormat.yMMMd(context.langCode);
    final ctl = ref.read(debtsProvider.notifier);
    final status = switch (d.status) {
      DebtStatus.open => d.overdue(today) ? l.debtOverdue : l.debtOpenLabel,
      DebtStatus.repaid => l.debtRepaid,
      DebtStatus.forgiven => l.debtForgiven,
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: SirajSpace.s),
      child: SirajCard(
        onTap: () => _pushEditor<void>(context, DebtEditor(debt: d)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(d.person.isEmpty ? '—' : d.person, style: tt.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis)),
            Text(formatMoney(context, d.status == DebtStatus.open ? d.outstanding : d.amount, d.currency), style: tt.titleMedium),
          ]),
          Text(
            [
              fmt.format(d.date),
              if (d.due != null) '${l.debtDue}: ${fmt.format(d.due!)}',
              if (d.witness.isNotEmpty) d.witness,
            ].join(' · '),
            style: tt.bodySmall,
          ),
          if (d.paid > 0 && d.status == DebtStatus.open)
            Text(l.debtPaidOf(formatMoney(context, d.paid, d.currency), formatMoney(context, d.amount, d.currency)), style: tt.bodySmall),
          Wrap(alignment: WrapAlignment.end, crossAxisAlignment: WrapCrossAlignment.center, spacing: 4, children: [
            Text(status, style: tt.labelMedium?.copyWith(color: d.overdue(today) ? t.danger : t.textSecondary)),
            if (d.status == DebtStatus.open) ...[
              TextButton(onPressed: () => _repay(context, ref), child: Text(l.debtRepay)),
              if (d.owedToMe)
                TextButton(
                  onPressed: () => _forgive(context, ref),
                  child: Text(l.debtForgive),
                ),
            ] else
              TextButton(onPressed: () => ctl.setStatus(d.id, DebtStatus.open), child: Text(l.debtReopen)),
          ]),
        ]),
      ),
    );
  }

  Future<void> _forgive(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.debtForgive),
        content: Text(l.debtForgiveNote),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.debtForgive)),
        ],
      ),
    );
    if (ok == true) await ref.read(debtsProvider.notifier).setStatus(debt.id, DebtStatus.forgiven);
  }

  Future<void> _repay(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final v = await showTextInputDialog<double>(
      context,
      title: l.debtRepay,
      initial: debt.outstanding.toStringAsFixed(2),
      label: l.debtAmount,
      suffix: debt.currency,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
      parse: parseAmount,
    );
    if (v != null) await ref.read(debtsProvider.notifier).repay(debt.id, v);
  }
}

class DebtEditor extends ConsumerStatefulWidget {
  const DebtEditor({super.key, this.debt});
  final Debt? debt;
  @override
  ConsumerState<DebtEditor> createState() => _DebtEditorState();
}

class _DebtEditorState extends ConsumerState<DebtEditor> {
  late bool _toMe = widget.debt?.owedToMe ?? true;
  late final _person = TextEditingController(text: widget.debt?.person ?? '');
  late final _amount = TextEditingController(text: widget.debt?.amount.toStringAsFixed(2) ?? '');
  late final _witness = TextEditingController(text: widget.debt?.witness ?? '');
  late final _note = TextEditingController(text: widget.debt?.note ?? '');
  late String _currency = widget.debt?.currency ?? 'EUR';
  late DateTime _date = widget.debt?.date ?? ref.read(todayProvider);
  late DateTime? _due = widget.debt?.due;
  bool _tried = false;

  @override
  void dispose() {
    for (final c in [_person, _amount, _witness, _note]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final fmt = DateFormat.yMMMMd(context.langCode);
    final amount = parseAmount(_amount.text);
    final ctl = ref.read(debtsProvider.notifier);

    Future<void> save() async {
      // Read the field at tap time, not from the last build.
      final amount = parseAmount(_amount.text);
      setState(() => _tried = true);
      if (amount == null) return;
      final old = widget.debt;
      await ctl.put(Debt(
        id: old?.id ?? newRecordId(ref.read(clockProvider)()),
        owedToMe: _toMe,
        person: _person.text.trim(),
        amount: amount,
        currency: _currency,
        date: _date,
        due: _due,
        witness: _witness.text.trim(),
        note: _note.text.trim(),
        status: old?.status ?? DebtStatus.open,
        paid: (old?.paid ?? 0).clamp(0, amount).toDouble(),
      ));
      if (context.mounted) Navigator.pop(context);
    }

    Future<DateTime?> pick(DateTime initial) => showDatePicker(
          context: context,
          initialDate: initial,
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.debt == null ? l.debtAdd : l.edit),
        actions: [
          if (widget.debt != null)
            IconButton(
              tooltip: l.delete,
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                await ctl.remove(widget.debt!.id);
                if (context.mounted) Navigator.pop(context);
              },
            ),
          TextButton(onPressed: save, child: Text(l.save)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(SirajSpace.page),
        children: [
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: true, label: Text(l.debtOwedToMe), icon: const Icon(Icons.call_received)),
              ButtonSegment(value: false, label: Text(l.debtIOwe), icon: const Icon(Icons.call_made)),
            ],
            selected: {_toMe},
            onSelectionChanged: (s) => setState(() => _toMe = s.first),
          ),
          const SizedBox(height: SirajSpace.m),
          TextField(controller: _person, decoration: InputDecoration(labelText: l.debtPerson), textCapitalization: TextCapitalization.words),
          const SizedBox(height: SirajSpace.s),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: TextField(
                controller: _amount,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(labelText: l.debtAmount, errorText: _tried && amount == null ? l.invalidAmount : null),
              ),
            ),
            const SizedBox(width: SirajSpace.m),
            DropdownButton<String>(
              value: _currency,
              items: [for (final c in currencies) DropdownMenuItem(value: c, child: Text(c))],
              onChanged: (v) => setState(() => _currency = v ?? _currency),
            ),
          ]),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event_outlined),
            title: Text(l.debtDate),
            subtitle: Text(fmt.format(_date)),
            onTap: () async {
              final d = await pick(_date);
              if (d != null) setState(() => _date = d);
            },
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event_available_outlined),
            title: Text(l.debtDue),
            subtitle: Text(_due == null ? l.debtNoDue : fmt.format(_due!)),
            trailing: _due == null ? null : IconButton(tooltip: l.debtNoDue, onPressed: () => setState(() => _due = null), icon: const Icon(Icons.clear)),
            onTap: () async {
              final d = await pick(_due ?? _date.add(const Duration(days: 30)));
              if (d != null) setState(() => _due = d);
            },
          ),
          TextField(controller: _witness, decoration: InputDecoration(labelText: l.debtWitness)),
          const SizedBox(height: SirajSpace.s),
          TextField(controller: _note, maxLines: 3, decoration: InputDecoration(labelText: l.debtNote)),
          const SizedBox(height: SirajSpace.m),
          _privacyRow(context, l.debtsDesc),
        ],
      ),
    );
  }
}

// ===================================================================== sadaqah

class SadaqahScreen extends ConsumerStatefulWidget {
  const SadaqahScreen({super.key});
  @override
  ConsumerState<SadaqahScreen> createState() => _SadaqahScreenState();
}

class _SadaqahScreenState extends ConsumerState<SadaqahScreen> {
  int? _year;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final list = ref.watch(sadaqahProvider);
    final thisYear = ref.watch(todayProvider).year;
    final year = _year ?? thisYear;
    final totals = yearTotals(list, year);
    final ofYear = list.where((d) => d.date.year == year).toList();
    final fmt = DateFormat.yMMMd(context.langCode);
    return SirajPage(
      title: l.sadaqahTitle,
      showBack: true,
      children: [
        _privacyRow(context, l.sadaqahDesc),
        const SizedBox(height: SirajSpace.m),
        FilledButton.icon(
          onPressed: () => _pushEditor<void>(context, const DonationEditor()),
          icon: const Icon(Icons.volunteer_activism_outlined),
          label: Text(l.sadaqahAdd),
        ),
        const SizedBox(height: SirajSpace.m),
        Row(children: [
          IconButton(
            tooltip: l.previousYear,
            onPressed: () => setState(() => _year = year - 1),
            icon: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_right : Icons.chevron_left),
          ),
          Expanded(child: Text(l.sadaqahYear(year), textAlign: TextAlign.center, style: tt.titleMedium)),
          IconButton(
            tooltip: l.nextYear,
            onPressed: year >= thisYear ? null : () => setState(() => _year = year + 1),
            icon: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left : Icons.chevron_right),
          ),
        ]),
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.sadaqahTotal, style: tt.labelLarge),
            Text(_totals(context, totals.all), style: tt.titleLarge),
            const SizedBox(height: SirajSpace.s),
            Text(l.sadaqahWithReceipt, style: tt.labelLarge),
            Text(_totals(context, totals.withReceipt), style: tt.bodyLarge),
            if (ofYear.isNotEmpty)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  onPressed: () => SharePlus.instance.share(ShareParams(
                    files: [
                      XFile.fromData(
                        Uint8List.fromList(utf8Bom(donationsCsv(list, year))),
                        mimeType: 'text/csv',
                        name: 'siraj-sadaqah-$year.csv',
                      ),
                    ],
                    fileNameOverrides: ['siraj-sadaqah-$year.csv'],
                  )),
                  icon: const Icon(Icons.ios_share),
                  label: Text(l.sadaqahExport),
                ),
              ),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        if (ofYear.isEmpty) Text(l.sadaqahEmpty, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
        for (final d in ofYear)
          Padding(
            padding: const EdgeInsets.only(bottom: SirajSpace.s),
            child: SirajCard(
              onTap: () => _pushEditor<void>(context, DonationEditor(donation: d)),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(d.recipient.isEmpty ? fmt.format(d.date) : d.recipient, style: tt.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text([if (d.recipient.isNotEmpty) fmt.format(d.date), if (d.note.isNotEmpty) d.note].join(' · '), style: tt.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                  ]),
                ),
                if (d.receipt) Padding(padding: const EdgeInsetsDirectional.only(end: 6), child: Icon(Icons.receipt_long_outlined, size: 18, color: t.primary)),
                Text(formatMoney(context, d.amount, d.currency), style: tt.titleSmall),
              ]),
            ),
          ),
      ],
    );
  }
}

/// UTF-8 bytes with a byte order mark, so spreadsheet apps detect umlauts correctly.
List<int> utf8Bom(String s) => [0xEF, 0xBB, 0xBF, ...const Utf8Encoder().convert(s)];

class DonationEditor extends ConsumerStatefulWidget {
  const DonationEditor({super.key, this.donation});
  final Donation? donation;
  @override
  ConsumerState<DonationEditor> createState() => _DonationEditorState();
}

class _DonationEditorState extends ConsumerState<DonationEditor> {
  late final _amount = TextEditingController(text: widget.donation?.amount.toStringAsFixed(2) ?? '');
  late final _recipient = TextEditingController(text: widget.donation?.recipient ?? '');
  late final _note = TextEditingController(text: widget.donation?.note ?? '');
  late String _currency = widget.donation?.currency ?? 'EUR';
  late DateTime _date = widget.donation?.date ?? ref.read(todayProvider);
  late bool _receipt = widget.donation?.receipt ?? false;
  bool _tried = false;

  @override
  void dispose() {
    for (final c in [_amount, _recipient, _note]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final amount = parseAmount(_amount.text);
    final ctl = ref.read(sadaqahProvider.notifier);

    Future<void> save() async {
      // Read the field at tap time, not from the last build.
      final amount = parseAmount(_amount.text);
      setState(() => _tried = true);
      if (amount == null) return;
      await ctl.put(Donation(
        id: widget.donation?.id ?? newRecordId(ref.read(clockProvider)()),
        date: _date,
        amount: amount,
        currency: _currency,
        recipient: _recipient.text.trim(),
        note: _note.text.trim(),
        receipt: _receipt,
      ));
      if (context.mounted) Navigator.pop(context);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.donation == null ? l.sadaqahAdd : l.edit),
        actions: [
          if (widget.donation != null)
            IconButton(
              tooltip: l.delete,
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                await ctl.remove(widget.donation!.id);
                if (context.mounted) Navigator.pop(context);
              },
            ),
          TextButton(onPressed: save, child: Text(l.save)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(SirajSpace.page),
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: TextField(
                controller: _amount,
                autofocus: widget.donation == null,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(labelText: l.debtAmount, errorText: _tried && amount == null ? l.invalidAmount : null),
              ),
            ),
            const SizedBox(width: SirajSpace.m),
            DropdownButton<String>(
              value: _currency,
              items: [for (final c in currencies) DropdownMenuItem(value: c, child: Text(c))],
              onChanged: (v) => setState(() => _currency = v ?? _currency),
            ),
          ]),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event_outlined),
            title: Text(l.debtDate),
            subtitle: Text(DateFormat.yMMMMd(context.langCode).format(_date)),
            onTap: () async {
              final d = await showDatePicker(context: context, initialDate: _date, firstDate: DateTime(2000), lastDate: DateTime(2100));
              if (d != null) setState(() => _date = d);
            },
          ),
          TextField(controller: _recipient, decoration: InputDecoration(labelText: l.sadaqahRecipient)),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _receipt,
            onChanged: (v) => setState(() => _receipt = v),
            title: Text(l.sadaqahReceipt),
          ),
          TextField(controller: _note, maxLines: 3, decoration: InputDecoration(labelText: l.debtNote)),
          const SizedBox(height: SirajSpace.m),
          _privacyRow(context, l.sadaqahDesc),
        ],
      ),
    );
  }
}
