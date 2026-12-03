import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import 'ramadan_logic.dart';

/// Zakat al-mal calculator. All inputs stay on the device and are not stored.
class ZakatScreen extends StatefulWidget {
  const ZakatScreen({super.key});
  @override
  State<ZakatScreen> createState() => _ZakatScreenState();
}

class _ZakatScreenState extends State<ZakatScreen> {
  final _c = {for (final k in ['cash', 'gold', 'silver', 'goldPrice', 'silverPrice', 'trade', 'receivables', 'debts']) k: TextEditingController()};
  NisabBasis _basis = NisabBasis.gold;

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  double _v(String k) => double.tryParse(_c[k]!.text.replaceAll(',', '.').trim()) ?? 0;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final nf = NumberFormat.decimalPatternDigits(locale: context.langCode, decimalDigits: 2);
    final r = calculateZakat(ZakatInput(
      cash: _v('cash'),
      goldGrams: _v('gold'),
      silverGrams: _v('silver'),
      goldPricePerGram: _v('goldPrice'),
      silverPricePerGram: _v('silverPrice'),
      tradeGoods: _v('trade'),
      receivables: _v('receivables'),
      debts: _v('debts'),
      nisabBasis: _basis,
    ));
    Widget field(String k, String label, {String? suffix}) => Padding(
          padding: const EdgeInsets.only(bottom: SirajSpace.s),
          child: TextField(
            controller: _c[k],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
            decoration: InputDecoration(labelText: label, suffixText: suffix, border: const OutlineInputBorder()),
            onChanged: (_) => setState(() {}),
          ),
        );
    return SirajPage(
      title: l.zakatCalculator,
      showBack: true,
      children: [
        Text(l.zakatIntro, style: tt.bodyMedium?.copyWith(color: t.textSecondary)),
        const SizedBox(height: SirajSpace.m),
        SectionHeader(l.zakatPrices, icon: Icons.sell_outlined),
        const SizedBox(height: SirajSpace.s),
        field('goldPrice', l.zakatGoldPrice),
        field('silverPrice', l.zakatSilverPrice),
        const SizedBox(height: SirajSpace.s),
        SectionHeader(l.zakatAssets, icon: Icons.account_balance_wallet_outlined),
        const SizedBox(height: SirajSpace.s),
        field('cash', l.zakatCash),
        field('gold', l.zakatGoldGrams, suffix: 'g'),
        field('silver', l.zakatSilverGrams, suffix: 'g'),
        field('trade', l.zakatTrade),
        field('receivables', l.zakatReceivables),
        field('debts', l.zakatDebts),
        SegmentedButton<NisabBasis>(
          segments: [
            ButtonSegment(value: NisabBasis.gold, label: Text(l.nisabGold)),
            ButtonSegment(value: NisabBasis.silver, label: Text(l.nisabSilver)),
          ],
          selected: {_basis},
          onSelectionChanged: (s) => setState(() => _basis = s.first),
        ),
        const SizedBox(height: SirajSpace.m),
        SirajCard(
          color: r.due ? t.primarySoft : null,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _row(context, l.zakatNetAssets, nf.format(r.netAssets)),
            _row(context, l.nisabGoldValue, nf.format(r.nisabGold)),
            _row(context, l.nisabSilverValue, nf.format(r.nisabSilver)),
            const Divider(),
            if (r.missingPrice)
              Text(l.zakatEnterPrice, style: tt.bodyMedium?.copyWith(color: t.danger))
            else if (r.due)
              _row(context, l.zakatDue, nf.format(r.amount), strong: true)
            else
              Text(l.zakatNotDue, style: tt.bodyMedium),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.zakatDisclaimer, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
        TextButton.icon(onPressed: () => context.push(Routes.lesson('zakat')), icon: const Icon(Icons.menu_book_outlined), label: Text(l.zakatLearnMore)),
      ],
    );
  }

  Widget _row(BuildContext context, String a, String b, {bool strong = false}) {
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(children: [
        Expanded(child: Text(a, style: strong ? tt.titleMedium : tt.bodyMedium)),
        Text(b, style: strong ? tt.titleLarge : tt.bodyMedium),
      ]),
    );
  }
}
