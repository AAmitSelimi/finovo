import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/siraj_tokens.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/widgets/components.dart';
import '../data/prayer_providers.dart';
import '../domain/prayer_models.dart';

/// Choose the location for prayer times: GPS (with permission), a city from
/// the list, or exact coordinates.
class LocationScreen extends ConsumerStatefulWidget {
  const LocationScreen({super.key});

  @override
  ConsumerState<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends ConsumerState<LocationScreen> {
  String _query = '';
  bool _detecting = false;

  Future<void> _detect() async {
    final l = context.l10n;
    setState(() => _detecting = true);
    try {
      await ref.read(locationProvider.notifier).detect(label: l.currentLocation);
      if (mounted) context.pop();
    } on LocationException catch (e) {
      if (!mounted) return;
      final msg = switch (e.error) {
        LocationError.serviceDisabled => l.locationErrorService,
        LocationError.permissionDenied => l.locationErrorDenied,
        LocationError.permissionDeniedForever => l.locationErrorDeniedForever,
        LocationError.unavailable => l.locationErrorUnavailable,
      };
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } finally {
      if (mounted) setState(() => _detecting = false);
    }
  }

  Future<void> _pick(City c) async {
    await ref.read(locationProvider.notifier).set(SavedLocation(
          name: c.name,
          latitude: c.lat,
          longitude: c.lng,
          source: LocationSource.city,
          country: c.country,
        ));
    if (mounted) context.pop();
  }

  Future<void> _manual() async {
    final l = context.l10n;
    final name = TextEditingController();
    final lat = TextEditingController();
    final lng = TextEditingController();
    final result = await showDialog<SavedLocation>(
      context: context,
      builder: (ctx) {
        String? error;
        return StatefulBuilder(builder: (ctx, setLocal) {
          return AlertDialog(
            title: Text(l.manualCoordinates),
            content: Column(mainAxisSize: MainAxisSize.min, children: [
              TextField(controller: name, decoration: InputDecoration(labelText: l.locationName)),
              const SizedBox(height: SirajSpace.s),
              TextField(
                controller: lat,
                keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                decoration: InputDecoration(labelText: l.latitude, hintText: '51.1805'),
              ),
              const SizedBox(height: SirajSpace.s),
              TextField(
                controller: lng,
                keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                decoration: InputDecoration(labelText: l.longitude, hintText: '6.4428'),
              ),
              if (error != null) ...[
                const SizedBox(height: SirajSpace.s),
                Text(error!, style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
              ],
            ]),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
              FilledButton(
                onPressed: () {
                  final a = double.tryParse(lat.text.replaceAll(',', '.').trim());
                  final b = double.tryParse(lng.text.replaceAll(',', '.').trim());
                  if (a == null || b == null || !SavedLocation.isValidCoordinate(a, b)) {
                    setLocal(() => error = l.invalidCoordinates);
                    return;
                  }
                  Navigator.pop(
                    ctx,
                    SavedLocation(
                      name: name.text.trim().isEmpty ? '${a.toStringAsFixed(3)}, ${b.toStringAsFixed(3)}' : name.text.trim(),
                      latitude: a,
                      longitude: b,
                      source: LocationSource.manual,
                    ),
                  );
                },
                child: Text(l.save),
              ),
            ],
          );
        });
      },
    );
    if (result != null) {
      await ref.read(locationProvider.notifier).set(result);
      if (mounted) context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    final cities = ref.watch(citiesProvider);
    final current = ref.watch(locationProvider);
    final q = _query.toLowerCase();
    return SirajPage(
      title: l.locationTitle,
      showBack: true,
      children: [
        Text(l.locationPrivacyNote, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: SirajSpace.m),
        FilledButton.icon(
          onPressed: _detecting ? null : _detect,
          icon: _detecting
              ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : const Icon(Icons.my_location),
          label: Text(l.useCurrentLocation),
        ),
        const SizedBox(height: SirajSpace.s),
        OutlinedButton.icon(onPressed: _manual, icon: const Icon(Icons.edit_location_alt_outlined), label: Text(l.manualCoordinates)),
        const SizedBox(height: SirajSpace.l),
        TextField(
          decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l.searchCity),
          onChanged: (v) => setState(() => _query = v),
        ),
        const SizedBox(height: SirajSpace.m),
        cities.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text(l.errorLoading),
          data: (list) {
            final filtered = list.where((c) => q.isEmpty || c.name.toLowerCase().contains(q)).toList();
            return SirajCard(
              padding: EdgeInsets.zero,
              child: Column(children: [
                for (final c in filtered)
                  ListTile(
                    title: Text(c.name),
                    subtitle: Text(c.country),
                    trailing: current?.name == c.name && current?.source == LocationSource.city
                        ? Icon(Icons.check_circle, color: t.primary)
                        : null,
                    onTap: () => _pick(c),
                  ),
                if (filtered.isEmpty) Padding(padding: const EdgeInsets.all(SirajSpace.l), child: Text(l.noResults)),
              ]),
            );
          },
        ),
      ],
    );
  }
}
