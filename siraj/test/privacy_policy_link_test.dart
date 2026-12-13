import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:siraj/features/settings/privacy_screen.dart';

void main() {
  test('privacy policy URL points to the generated pages', () {
    expect(privacyPolicyUri('de').toString(), 'https://aamitselimi.github.io/finovo/siraj/datenschutz.html');
    for (final lang in ['en', 'ar', 'sq', 'it', 'tr']) {
      expect(privacyPolicyUri(lang).toString(), 'https://aamitselimi.github.io/finovo/siraj/privacy.html');
    }
    // The pages exist in the repo-root docs/ folder that GitHub Pages serves.
    for (final f in ['datenschutz.html', 'privacy.html']) {
      final page = File('../docs/siraj/$f');
      expect(page.existsSync(), isTrue, reason: f);
      final text = page.readAsStringSync();
      expect(RegExp(r'\{[a-z_]+\}').hasMatch(text), isFalse, reason: 'unfilled placeholder in $f');
      expect(text.contains('['), isFalse, reason: 'draft marker in $f');
      expect(text.contains('Amit Selimi'), isTrue, reason: 'controller missing in $f');
    }
  });
}
