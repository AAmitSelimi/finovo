import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/prefs.dart';

/// Children's mode state incl. parental PIN (stored salted + hashed only).
class KidsState {
  const KidsState({this.active = false, this.pinHash, this.salt, this.letters = const {}, this.surahs = const {}, this.duas = const {}, this.bestQuiz = 0, this.quizzes = 0});

  /// When true the app stays in children's mode until the PIN is entered.
  final bool active;
  final String? pinHash;
  final String? salt;
  final Set<int> letters;
  final Set<int> surahs;
  final Set<String> duas;
  final int bestQuiz;
  final int quizzes;

  bool get hasPin => pinHash != null && salt != null;
  int get stars => letters.length + surahs.length * 3 + duas.length * 2 + bestQuiz;

  KidsState copyWith({bool? active, String? pinHash, String? salt, bool clearPin = false, Set<int>? letters, Set<int>? surahs, Set<String>? duas, int? bestQuiz, int? quizzes}) => KidsState(
        active: active ?? this.active,
        pinHash: clearPin ? null : (pinHash ?? this.pinHash),
        salt: clearPin ? null : (salt ?? this.salt),
        letters: letters ?? this.letters,
        surahs: surahs ?? this.surahs,
        duas: duas ?? this.duas,
        bestQuiz: bestQuiz ?? this.bestQuiz,
        quizzes: quizzes ?? this.quizzes,
      );

  Map<String, dynamic> toJson() => {
        'active': active,
        if (pinHash != null) 'pinHash': pinHash,
        if (salt != null) 'salt': salt,
        'letters': letters.toList()..sort(),
        'surahs': surahs.toList()..sort(),
        'duas': duas.toList()..sort(),
        'bestQuiz': bestQuiz,
        'quizzes': quizzes,
      };

  static KidsState fromJson(Map<String, dynamic>? j) {
    if (j == null) return const KidsState();
    Set<int> ints(Object? v) => {for (final i in (v as List? ?? const [])) if (i is int) i};
    return KidsState(
      active: j['active'] == true,
      pinHash: j['pinHash'] as String?,
      salt: j['salt'] as String?,
      letters: ints(j['letters']),
      surahs: ints(j['surahs']),
      duas: {for (final d in (j['duas'] as List? ?? const [])) if (d is String) d},
      bestQuiz: (j['bestQuiz'] as int?) ?? 0,
      quizzes: (j['quizzes'] as int?) ?? 0,
    );
  }
}

String hashPin(String pin, String salt) => sha256.convert(utf8.encode('$salt:$pin')).toString();
bool isValidPin(String pin) => RegExp(r'^\d{4,6}$').hasMatch(pin);

class KidsController extends Notifier<KidsState> {
  @override
  KidsState build() => KidsState.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.kids));

  Future<void> _save(KidsState s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.kids, s.toJson());
  }

  Future<void> setPin(String pin) {
    if (!isValidPin(pin)) throw ArgumentError('PIN must be 4–6 digits');
    final rnd = Random.secure();
    final salt = base64UrlEncode(List<int>.generate(16, (_) => rnd.nextInt(256)));
    return _save(state.copyWith(pinHash: hashPin(pin, salt), salt: salt));
  }

  bool checkPin(String pin) => !state.hasPin || hashPin(pin, state.salt!) == state.pinHash;

  Future<void> removePin(String currentPin) {
    if (!checkPin(currentPin)) return Future.value();
    return _save(state.copyWith(clearPin: true));
  }

  Future<void> enter() => _save(state.copyWith(active: true));

  /// Leaves children's mode; returns false if the PIN is wrong.
  Future<bool> exit(String pin) async {
    if (!checkPin(pin)) return false;
    await _save(state.copyWith(active: false));
    return true;
  }

  Future<void> learnLetter(int i) => _save(state.copyWith(letters: {...state.letters, i}));
  Future<void> learnSurah(int n) => _save(state.copyWith(surahs: {...state.surahs, n}));
  Future<void> learnDua(String id) => _save(state.copyWith(duas: {...state.duas, id}));
  Future<void> finishQuiz(int score) => _save(state.copyWith(bestQuiz: max(score, state.bestQuiz), quizzes: state.quizzes + 1));
  Future<void> resetProgress() => _save(KidsState(active: state.active, pinHash: state.pinHash, salt: state.salt));
}

final kidsProvider = NotifierProvider<KidsController, KidsState>(KidsController.new);
