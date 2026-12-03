import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/prefs.dart';
import '../quran/domain/quran_models.dart';

String newRecordId(DateTime now) => now.microsecondsSinceEpoch.toRadixString(36);

DateTime? _dt(Object? v) => v is String ? DateTime.tryParse(v) : null;
double _num(Object? v) => v is num ? v.toDouble() : 0;
String _str(Object? v) => v is String ? v : '';

// ---------------------------------------------------------------- journal

class JournalEntry {
  const JournalEntry({required this.id, required this.at, required this.text, this.ayah});
  final String id;
  final DateTime at;
  final String text;

  /// Ayah the entry reflects on (e.g. the ayah of the day), optional.
  final AyahRef? ayah;

  Map<String, dynamic> toJson() => {'id': id, 'at': at.toIso8601String(), 't': text, if (ayah != null) 'a': ayah!.key};

  static JournalEntry? fromJson(Object? j) {
    if (j is! Map) return null;
    final at = _dt(j['at']);
    final text = _str(j['t']).trim();
    if (at == null || text.isEmpty || j['id'] is! String) return null;
    return JournalEntry(id: j['id'] as String, at: at, text: text, ayah: j['a'] is String ? AyahRef.parse(j['a'] as String) : null);
  }
}

class JournalController extends Notifier<List<JournalEntry>> {
  @override
  List<JournalEntry> build() {
    final j = readJson(ref.watch(sharedPrefsProvider), PrefKeys.journal);
    final list = [for (final e in (j?['entries'] as List? ?? const [])) JournalEntry.fromJson(e)].whereType<JournalEntry>().toList()
      ..sort((a, b) => b.at.compareTo(a.at));
    return list;
  }

  Future<void> _save(List<JournalEntry> l) async {
    state = [...l]..sort((a, b) => b.at.compareTo(a.at));
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.journal, {'entries': [for (final e in state) e.toJson()]});
  }

  /// Adds or replaces an entry; empty text deletes it.
  Future<void> put(JournalEntry e) {
    final rest = state.where((x) => x.id != e.id).toList();
    return _save(e.text.trim().isEmpty ? rest : [...rest, JournalEntry(id: e.id, at: e.at, text: e.text.trim(), ayah: e.ayah)]);
  }

  Future<void> remove(String id) => _save(state.where((x) => x.id != id).toList());
}

final journalProvider = NotifierProvider<JournalController, List<JournalEntry>>(JournalController.new);

// ---------------------------------------------------------------- debts (Quran 2:282)

enum DebtStatus { open, repaid, forgiven }

class Debt {
  const Debt({
    required this.id,
    required this.owedToMe,
    required this.person,
    required this.amount,
    required this.currency,
    required this.date,
    this.due,
    this.witness = '',
    this.note = '',
    this.status = DebtStatus.open,
    this.paid = 0,
  });

  final String id;

  /// true: someone owes me; false: I owe someone.
  final bool owedToMe;
  final String person;
  final double amount;
  final String currency;
  final DateTime date;
  final DateTime? due;
  final String witness;
  final String note;
  final DebtStatus status;

  /// Partial repayments so far.
  final double paid;

  double get outstanding => status == DebtStatus.open ? (amount - paid).clamp(0, amount) : 0;
  bool overdue(DateTime today) => status == DebtStatus.open && due != null && DateTime(today.year, today.month, today.day).isAfter(due!);

  Debt copyWith({DebtStatus? status, double? paid}) => Debt(
        id: id,
        owedToMe: owedToMe,
        person: person,
        amount: amount,
        currency: currency,
        date: date,
        due: due,
        witness: witness,
        note: note,
        status: status ?? this.status,
        paid: paid ?? this.paid,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'toMe': owedToMe,
        'p': person,
        'amt': amount,
        'cur': currency,
        'd': date.toIso8601String(),
        if (due != null) 'due': due!.toIso8601String(),
        if (witness.isNotEmpty) 'w': witness,
        if (note.isNotEmpty) 'n': note,
        's': status.name,
        if (paid > 0) 'paid': paid,
      };

  static Debt? fromJson(Object? j) {
    if (j is! Map || j['id'] is! String) return null;
    final d = _dt(j['d']);
    final amt = _num(j['amt']);
    if (d == null || amt <= 0) return null;
    return Debt(
      id: j['id'] as String,
      owedToMe: j['toMe'] == true,
      person: _str(j['p']),
      amount: amt,
      currency: _str(j['cur']).isEmpty ? 'EUR' : _str(j['cur']),
      date: d,
      due: _dt(j['due']),
      witness: _str(j['w']),
      note: _str(j['n']),
      status: DebtStatus.values.asNameMap()[j['s']] ?? DebtStatus.open,
      paid: _num(j['paid']).clamp(0, amt),
    );
  }
}

class DebtsController extends Notifier<List<Debt>> {
  @override
  List<Debt> build() {
    final j = readJson(ref.watch(sharedPrefsProvider), PrefKeys.debts);
    return [for (final e in (j?['debts'] as List? ?? const [])) Debt.fromJson(e)].whereType<Debt>().toList();
  }

  Future<void> _save(List<Debt> l) async {
    state = l;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.debts, {'debts': [for (final d in l) d.toJson()]});
  }

  Future<void> put(Debt d) => _save([...state.where((x) => x.id != d.id), d]);
  Future<void> remove(String id) => _save(state.where((x) => x.id != id).toList());

  /// Records a (partial) repayment; the debt is closed once fully repaid.
  Future<void> repay(String id, double value) {
    final d = state.where((x) => x.id == id).firstOrNull;
    if (d == null || value <= 0) return Future.value();
    final paid = (d.paid + value).clamp(0, d.amount).toDouble();
    return put(d.copyWith(paid: paid, status: paid >= d.amount ? DebtStatus.repaid : DebtStatus.open));
  }

  Future<void> setStatus(String id, DebtStatus s) {
    final d = state.where((x) => x.id == id).firstOrNull;
    return d == null ? Future.value() : put(d.copyWith(status: s));
  }
}

final debtsProvider = NotifierProvider<DebtsController, List<Debt>>(DebtsController.new);

/// Sum of open amounts per currency.
Map<String, double> openTotals(Iterable<Debt> debts, {required bool owedToMe}) {
  final out = <String, double>{};
  for (final d in debts) {
    if (d.owedToMe == owedToMe && d.outstanding > 0) out[d.currency] = (out[d.currency] ?? 0) + d.outstanding;
  }
  return out;
}

// ---------------------------------------------------------------- sadaqah

class Donation {
  const Donation({
    required this.id,
    required this.date,
    required this.amount,
    required this.currency,
    this.recipient = '',
    this.note = '',
    this.receipt = false,
  });
  final String id;
  final DateTime date;
  final double amount;
  final String currency;
  final String recipient;
  final String note;

  /// A donation receipt (Zuwendungsbestätigung) is available, e.g. for the tax return.
  final bool receipt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'd': date.toIso8601String(),
        'amt': amount,
        'cur': currency,
        if (recipient.isNotEmpty) 'r': recipient,
        if (note.isNotEmpty) 'n': note,
        if (receipt) 'rc': true,
      };

  static Donation? fromJson(Object? j) {
    if (j is! Map || j['id'] is! String) return null;
    final d = _dt(j['d']);
    final amt = _num(j['amt']);
    if (d == null || amt <= 0) return null;
    return Donation(
      id: j['id'] as String,
      date: d,
      amount: amt,
      currency: _str(j['cur']).isEmpty ? 'EUR' : _str(j['cur']),
      recipient: _str(j['r']),
      note: _str(j['n']),
      receipt: j['rc'] == true,
    );
  }
}

class SadaqahController extends Notifier<List<Donation>> {
  @override
  List<Donation> build() {
    final j = readJson(ref.watch(sharedPrefsProvider), PrefKeys.sadaqah);
    return [for (final e in (j?['donations'] as List? ?? const [])) Donation.fromJson(e)].whereType<Donation>().toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  Future<void> _save(List<Donation> l) async {
    state = [...l]..sort((a, b) => b.date.compareTo(a.date));
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.sadaqah, {'donations': [for (final d in state) d.toJson()]});
  }

  Future<void> put(Donation d) => _save([...state.where((x) => x.id != d.id), d]);
  Future<void> remove(String id) => _save(state.where((x) => x.id != id).toList());
}

final sadaqahProvider = NotifierProvider<SadaqahController, List<Donation>>(SadaqahController.new);

/// Totals of one calendar year per currency: (all, with receipt).
({Map<String, double> all, Map<String, double> withReceipt}) yearTotals(Iterable<Donation> list, int year) {
  final all = <String, double>{}, rc = <String, double>{};
  for (final d in list.where((d) => d.date.year == year)) {
    all[d.currency] = (all[d.currency] ?? 0) + d.amount;
    if (d.receipt) rc[d.currency] = (rc[d.currency] ?? 0) + d.amount;
  }
  return (all: all, withReceipt: rc);
}

/// CSV of one year's donations (for the tax return), semicolon-separated as German spreadsheet apps expect.
String donationsCsv(Iterable<Donation> list, int year) {
  String q(String s) => '"${s.replaceAll('"', '""')}"';
  final rows = list.where((d) => d.date.year == year).toList()..sort((a, b) => a.date.compareTo(b.date));
  return [
    'date;amount;currency;recipient;receipt;note',
    for (final d in rows)
      [
        '${d.date.year.toString().padLeft(4, '0')}-${d.date.month.toString().padLeft(2, '0')}-${d.date.day.toString().padLeft(2, '0')}',
        d.amount.toStringAsFixed(2),
        d.currency,
        q(d.recipient),
        d.receipt ? 'yes' : 'no',
        q(d.note),
      ].join(';'),
  ].join('\n');
}
