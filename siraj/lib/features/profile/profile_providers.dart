import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/prefs.dart';

/// The user's display name (stored only on this device).
class ProfileNameController extends Notifier<String> {
  @override
  String build() => ref.watch(sharedPrefsProvider).getString(PrefKeys.profileName) ?? '';

  Future<void> set(String name) async {
    final trimmed = name.trim();
    state = trimmed.length > 40 ? trimmed.substring(0, 40) : trimmed;
    await ref.read(sharedPrefsProvider).setString(PrefKeys.profileName, state);
  }
}

final profileNameProvider =
    NotifierProvider<ProfileNameController, String>(ProfileNameController.new);

/// Dashboard sections the user can show or hide.
enum DashboardSection { prayer, quranProgress, date, ayah, shortcuts }

class DashboardController extends Notifier<Set<DashboardSection>> {
  @override
  Set<DashboardSection> build() {
    final hidden = ref.watch(sharedPrefsProvider).getStringList(PrefKeys.dashboard) ?? const [];
    return {
      for (final s in DashboardSection.values)
        if (!hidden.contains(s.name)) s,
    };
  }

  Future<void> toggle(DashboardSection s, bool visible) async {
    state = visible ? {...state, s} : ({...state}..remove(s));
    await ref.read(sharedPrefsProvider).setStringList(PrefKeys.dashboard, [
      for (final x in DashboardSection.values)
        if (!state.contains(x)) x.name,
    ]);
  }
}

final dashboardProvider =
    NotifierProvider<DashboardController, Set<DashboardSection>>(DashboardController.new);
