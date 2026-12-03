"""Finds near-identical ayahs (mutashabihat) in the verified Tanzil text.

Purely computational: words are compared after removing diacritics and
Quranic annotation marks; the app always displays the original verified
text. Output: assets/quran/similar.json  {"s:a": ["s:a", ...]} (symmetric).
Run: python3 tool/build_similar_ayahs.py
"""
import difflib, json, os, re
from collections import defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
quran = json.load(open(os.path.join(ROOT, 'assets/quran/quran_uthmani.json'), encoding='utf-8'))

MARKS = re.compile('[ؐ-ًؚ-ٰٟۖ-ۭـ࣓-ࣿ]')
def norm_word(w):
    w = MARKS.sub('', w)
    w = w.replace('ٱ', 'ا').replace('آ', 'ا').replace('أ', 'ا').replace('إ', 'ا')
    w = w.replace('ى', 'ي').replace('ة', 'ه')
    return w

ayahs = []  # (key, words)
for s, verses in enumerate(quran, 1):
    for a, text in enumerate(verses, 1):
        words = [norm_word(w) for w in text.split()]
        words = [w for w in words if w]
        ayahs.append((f'{s}:{a}', words))

MIN_WORDS = 4
grams = defaultdict(set)
for i, (_, w) in enumerate(ayahs):
    if len(w) < MIN_WORDS: continue
    for j in range(len(w) - 2):
        grams[tuple(w[j:j + 3])].add(i)

pairs = defaultdict(int)
for ids in grams.values():
    if len(ids) > 60: continue  # very common phrases (e.g. formulae) say little
    ids = sorted(ids)
    for x in range(len(ids)):
        for y in range(x + 1, len(ids)):
            pairs[(ids[x], ids[y])] += 1

similar = defaultdict(list)
for (i, j), shared in pairs.items():
    a, b = ayahs[i][1], ayahs[j][1]
    if shared < 2 or a == b: continue  # identical repeats are not "similar but different"
    if max(len(a), len(b)) > 2.2 * min(len(a), len(b)): continue
    r = difflib.SequenceMatcher(None, a, b, autojunk=False).ratio()
    if r >= 0.62:
        similar[ayahs[i][0]].append((r, ayahs[j][0]))
        similar[ayahs[j][0]].append((r, ayahs[i][0]))

out = {k: [x for _, x in sorted(v, key=lambda t: (-t[0], t[1]))[:6]] for k, v in similar.items()}
# keep symmetry after the cap
for k in list(out):
    for x in out[k]:
        out.setdefault(x, [])
        if k not in out[x]: out[x].append(k)
def keyorder(k): s, a = k.split(':'); return (int(s), int(a))
out = {k: sorted(out[k], key=keyorder) for k in sorted(out, key=keyorder)}
with open(os.path.join(ROOT, 'assets/quran/similar.json'), 'w', encoding='utf-8') as f:
    json.dump(out, f, separators=(',', ':'))
print('ayahs with similar verses:', len(out), 'links:', sum(map(len, out.values())) // 2)
