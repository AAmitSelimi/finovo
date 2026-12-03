"""Builds assets/quran/morphology.json from the Quranic Arabic Corpus
morphology (v0.4, fork with fixes by mustafa0x/quran-morphology).

Nothing is generated: every lemma, root and grammatical tag is taken from the
corpus annotation. The script only re-encodes it compactly:

  roots:  ["سمو", ...]
  lemmas: [[lemma, rootIndex or -1, "N"|"V"|"P"], ...]   (most frequent first)
  feats:  ["N|ACT_PCPL|VF:1|M|GEN|DET", ...]               (tags of the stem)
  words:  [[ "lemma.feat lemma.feat ...", ... ayahs ], ... surahs]

One entry per word as the corpus divides the verse. For each word the stem
segment is used (the first segment with a root, otherwise the first segment
that is not a prefix/suffix); "DET" is added when the word carries the article.

Licence: the Quranic Arabic Corpus is GNU GPL; the app names the source and
does not change the annotation (see SOURCES.json "morphology").
Run: python3 tool/build_morphology.py
"""
import hashlib, json, os, urllib.request
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
URL = 'https://raw.githubusercontent.com/mustafa0x/quran-morphology/master/quran-morphology.txt'
CACHE = os.path.join(ROOT, 'build/content_src/quran-morphology.txt')

if not os.path.exists(CACHE):
    os.makedirs(os.path.dirname(CACHE), exist_ok=True)
    urllib.request.urlretrieve(URL, CACHE)
raw = open(CACHE, 'rb').read()
sha = hashlib.sha256(raw).hexdigest()

words = defaultdict(list)  # (s, a, w) -> [(form, tag, feats)]
for line in raw.decode('utf-8').splitlines():
    if not line.strip():
        continue
    loc, form, tag, feats = line.split('\t')
    s, a, w, _ = map(int, loc.split(':'))
    words[(s, a, w)].append((form, tag, feats.split('|')))

def field(fs, key):
    for f in fs:
        if f.startswith(key + ':'):
            return f[len(key) + 1:]
    return None

def stem(segs):
    for seg in segs:
        if field(seg[2], 'ROOT'):
            return seg
    for seg in segs:
        if 'PREF' not in seg[2] and 'SUFF' not in seg[2]:
            return seg
    return segs[0]

entries = {}  # (s, a, w) -> (lemma key, feat string)
lemma_count = Counter()
lemma_pos = defaultdict(Counter)
for key, segs in words.items():
    form, tag, fs = stem(segs)
    lem = field(fs, 'LEM') or form
    root = field(fs, 'ROOT') or ''
    lk = (lem, root)
    lemma_count[lk] += 1
    lemma_pos[lk][tag] += 1
    keep = [f for f in fs if not (f.startswith('LEM:') or f.startswith('ROOT:') or f in ('PREF', 'SUFF'))]
    if any('DET' in seg[2] for seg in segs):
        keep.append('DET')
    entries[key] = (lk, '|'.join([tag] + keep))

lemmas = sorted(lemma_count, key=lambda k: (-lemma_count[k], k))
lemma_idx = {k: i for i, k in enumerate(lemmas)}
roots = sorted({r for _, r in lemmas if r})
root_idx = {r: i for i, r in enumerate(roots)}
feats = sorted({f for _, f in entries.values()})
feat_idx = {f: i for i, f in enumerate(feats)}

quran = json.load(open(os.path.join(ROOT, 'assets/quran/quran_uthmani.json'), encoding='utf-8'))
out_words = []
for s, verses in enumerate(quran, 1):
    sv = []
    for a in range(1, len(verses) + 1):
        ws, w = [], 1
        while (s, a, w) in entries:
            lk, f = entries[(s, a, w)]
            ws.append(f'{lemma_idx[lk]}.{feat_idx[f]}')
            w += 1
        assert ws, (s, a)
        sv.append(' '.join(ws))
    out_words.append(sv)

out = {
    'roots': roots,
    'lemmas': [[l, root_idx[r] if r else -1, lemma_pos[(l, r)].most_common(1)[0][0]] for l, r in lemmas],
    'feats': feats,
    'words': out_words,
}
path = os.path.join(ROOT, 'assets/quran/morphology.json')
with open(path, 'w', encoding='utf-8') as f:
    json.dump(out, f, ensure_ascii=False, separators=(',', ':'))

src_path = os.path.join(ROOT, 'assets/quran/SOURCES.json')
src = json.load(open(src_path, encoding='utf-8'))
src['morphology'] = {
    'file': 'morphology.json',
    'name': 'Quranic Arabic Corpus Morphology v0.4 (with corrections by mustafa0x/quran-morphology)',
    'source': 'corpus.quran.com (Kais Dukes, University of Leeds); fork: github.com/mustafa0x/quran-morphology',
    'licence': 'GNU General Public License; annotation not modified, only re-encoded',
    'upstream': URL,
    'upstreamSha256': sha,
    'note': 'Lemmas, roots and grammar tags per word. No word-by-word meanings.',
}
src['checksums']['morphology.json'] = hashlib.sha256(open(path, 'rb').read()).hexdigest()
with open(src_path, 'w', encoding='utf-8') as f:
    json.dump(src, f, ensure_ascii=False, separators=(',', ':'))
print('words', len(entries), 'lemmas', len(lemmas), 'roots', len(roots), 'feats', len(feats), 'bytes', os.path.getsize(path))
