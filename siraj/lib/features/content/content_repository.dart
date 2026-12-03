import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'content_models.dart';

/// Loads the bundled, checksummed religious content (assets/content).
class ContentRepository {
  ContentRepository(this.bundle);
  final AssetBundle bundle;

  Future<String> _s(String f) => bundle.loadString('assets/content/$f');

  Future<ContentLibrary> load() async {
    final parts = await Future.wait([_s('duas.json'), _s('hadith.json'), _s('lessons.json'), _s('nawawi.json'), _s('prophets.json')]);
    return ContentLibrary.fromJson(
      duas: jsonDecode(parts[0]) as Map<String, dynamic>,
      hadith: jsonDecode(parts[1]) as Map<String, dynamic>,
      lessons: jsonDecode(parts[2]) as List<dynamic>,
      nawawi: jsonDecode(parts[3]) as List<dynamic>,
      prophets: jsonDecode(parts[4]) as List<dynamic>,
    );
  }

  Future<Map<String, dynamic>> sources() async => jsonDecode(await _s('SOURCES.json')) as Map<String, dynamic>;
}

final contentRepositoryProvider = Provider<ContentRepository>((ref) => ContentRepository(rootBundle));

final contentProvider = FutureProvider<ContentLibrary>((ref) => ref.watch(contentRepositoryProvider).load());
