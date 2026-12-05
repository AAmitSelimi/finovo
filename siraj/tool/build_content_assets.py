#!/usr/bin/env python3
"""Builds assets/content/*.json from tool/content_spec.py + verified upstream data.

Upstream: fawazahmed0/hadith-api (public domain / Unlicense), editions
ara-<collection> and eng-<collection>, release branch "1".

Primary texts are COPIED VERBATIM. Dua Arabic text is an exact substring of
the upstream Arabic hadith text (verified). The builder aborts if a marker is
missing, a hadith is missing, or a prophet's ayah does not mention the name.

Usage: python3 tool/build_content_assets.py [cache_dir]
"""
import hashlib, json, os, re, sys, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tool'))
import content_spec as spec  # noqa: E402

CACHE = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, 'build', 'content_src')
OUT = os.path.join(ROOT, 'assets', 'content')
BASE = 'https://raw.githubusercontent.com/fawazahmed0/hadith-api/1/editions/'
os.makedirs(CACHE, exist_ok=True)
os.makedirs(OUT, exist_ok=True)

_editions = {}
def edition(name):
    if name not in _editions:
        p = os.path.join(CACHE, name + '.json')
        if not os.path.exists(p):
            print('download', name)
            urllib.request.urlretrieve(BASE + name + '.min.json', p)
        d = json.load(open(p, encoding='utf-8'))
        _editions[name] = {h['hadithnumber']: h for h in d['hadiths']}
    return _editions[name]

def fail(msg):
    raise SystemExit('ERROR: ' + msg)

STRIP = re.compile(r'[ً-ْٰـ‏ٱ]')
def norm_map(s):
    out, idx = [], []
    for i, ch in enumerate(s):
        if STRIP.match(ch):
            continue
        ch = {'أ': 'ا', 'إ': 'ا', 'آ': 'ا', 'ى': 'ى'}.get(ch, ch)
        out.append(ch); idx.append(i)
    return ''.join(out), idx

def norm(s):
    return norm_map(s)[0]

def cite_number(h):
    n = str(h['arabicnumber'])
    return n.split('.')[0] if '.' in n else n

hadith_out = {}
def add_hadith(key):
    coll, num = key.split(':'); num = int(num)
    ar = edition('ara-' + coll).get(num)
    en = edition('eng-' + coll).get(num)
    if not ar or not en or not ar['text'].strip() or not en['text'].strip():
        fail('missing hadith ' + key)
    hadith_out[key] = {
        'collection': coll, 'number': cite_number(ar),
        'book': ar['reference']['book'], 'inBook': ar['reference']['hadith'],
        'ar': ar['text'].strip(), 'en': en['text'].strip(),
    }
    return hadith_out[key]

def extract(text, seg, start=None, end=None):
    parts = text.split('"')
    if seg >= len(parts):
        fail('segment %d out of range' % seg)
    s = parts[seg]
    n, idx = norm_map(s)
    a, b = 0, len(n)
    if start:
        a = n.find(norm(start))
        if a < 0: fail('start marker not found: ' + start)
    if end:
        e = n.find(norm(end), a)
        if e < 0: fail('end marker not found: ' + end)
        b = e + len(norm(end))
    oa = idx[a] if a < len(idx) else len(s)
    ob = idx[b] if b < len(idx) else len(s)
    # extend to include trailing diacritics of the last letter
    while ob < len(s) and STRIP.match(s[ob]) and s[ob] != '‏':
        ob += 1
    out = s[oa:ob].strip(' ‏.،,')
    out = re.sub(r'[‏]', '', out).strip()
    out = out.rstrip('‏.،, ')
    if not out or out not in text.replace('‏', ''):
        # verbatim guarantee: result (minus RLM marks) must exist in source
        if out not in re.sub('‏', '', text):
            fail('extraction not verbatim')
    return out

def cut(out, source, first, last):
    """Removes the passage from marker [first] to marker [last] (inclusive,
    unvocalised) and puts ' … ' in its place. Both remaining parts must
    still be verbatim substrings of [source]."""
    n, idx = norm_map(out)
    a = n.find(norm(first))
    if a < 0: fail('skip start marker not found: ' + first)
    e = n.find(norm(last), a)
    if e < 0: fail('skip end marker not found: ' + last)
    b = e + len(norm(last))
    oa = idx[a]
    ob = idx[b] if b < len(idx) else len(out)
    left = out[:oa].rstrip(' ،,.')
    right = out[ob:].lstrip(' ،,.')
    plain = re.sub('‏', '', source)
    if not left or not right or left not in plain or right not in plain:
        fail('skip result not verbatim')
    return left + ' … ' + right

# ---- duas
duas = []
for d in spec.HADITH_DUAS:
    h = add_hadith(d['ref'])
    ar = extract(h['ar'], d['seg'], d.get('start'), d.get('end'))
    for first, last in d.get('skip', []):
        ar = cut(ar, h['ar'], first, last)
    duas.append({
        'id': d['id'], 'cat': d['cat'], 'also': d.get('also', []), 'kind': 'hadith',
        'ref': d['ref'], 'ar': ar, 'repeat': d.get('repeat', 1),
        'translit': d.get('translit'), 'de': d.get('de'), 'review': 'pending',
    })
for d in spec.QURAN_DUAS:
    duas.append({'id': d['id'], 'cat': d['cat'], 'also': d.get('also', []), 'kind': 'quran',
                 'ayahs': [list(a) for a in d['ayahs']], 'repeat': 1})
ids = [d['id'] for d in duas]
if len(ids) != len(set(ids)): fail('duplicate dua id')
cats = [c for c, _ in spec.DUA_CATEGORIES]
if len(cats) != 10: fail('need 10 categories')
for d in duas:
    if d['cat'] not in cats: fail('unknown category ' + d['cat'])

# ---- lessons
for key in spec.LESSON_HADITH:
    add_hadith(key)
quran_meta = json.load(open(os.path.join(ROOT, 'assets/quran/meta.json'), encoding='utf-8'))
counts = [s['count'] for s in quran_meta['surahs']]
def check_ref(r):
    k = r.split(':')
    if k[0] == 'q':
        s, a = int(k[1]), int(k[2])
        if not (1 <= s <= 114 and 1 <= a <= counts[s - 1]): fail('bad ayah ' + r)
    elif k[0] == 'h':
        key = k[1] + ':' + k[2]
        if key not in hadith_out: add_hadith(key)
    else:
        fail('bad ref ' + r)
lessons = []
for l in spec.LESSONS:
    for part in [l['intro']] + l['steps'] + l.get('madhab', []):
        for r in part['refs']: check_ref(r)
        if part.get('dua') and part['dua'] not in ids: fail('unknown dua ' + part['dua'])
    lessons.append({**l, 'review': 'pending'})

# ---- 40 hadith an-Nawawi (complete, verbatim)
nawawi = []
for n in sorted(edition('ara-nawawi')):
    ar = edition('ara-nawawi')[n]['text'].strip(); en = edition('eng-nawawi')[n]['text'].strip()
    if ar and en:
        nawawi.append({'n': n, 'ar': ar, 'en': en})
if len(nawawi) != 42: fail('nawawi count %d' % len(nawawi))

# ---- prophets (verified against English Quran translation)
en_q = json.load(open(os.path.join(ROOT, 'assets/quran/translations/en.json'), encoding='utf-8'))
prophets = []
for pid, name, ar, (s, a), match in spec.PROPHETS:
    verse = en_q[s - 1][a - 1]
    if not any(m in verse for m in match):
        fail('prophet %s not found in %d:%d: %s' % (pid, s, a, verse[:120]))
    prophets.append({'id': pid, 'name': name, 'ar': ar, 'ayah': [s, a]})

# ---- write
def write(name, obj):
    p = os.path.join(OUT, name)
    with open(p, 'w', encoding='utf-8') as f:
        json.dump(obj, f, ensure_ascii=False, separators=(',', ':'))
    return hashlib.sha256(open(p, 'rb').read()).hexdigest()

checksums = {
    'hadith.json': write('hadith.json', hadith_out),
    'duas.json': write('duas.json', {'categories': [{'id': c, 'name': n} for c, n in spec.DUA_CATEGORIES], 'duas': duas}),
    'lessons.json': write('lessons.json', lessons),
    'nawawi.json': write('nawawi.json', nawawi),
    'prophets.json': write('prophets.json', prophets),
}
sources = {
    'hadith': {
        'upstream': 'https://github.com/fawazahmed0/hadith-api (branch 1)',
        'license': 'Unlicense (public domain), per upstream LICENSE',
        'editions': sorted({'ara-' + h['collection'] for h in hadith_out.values()} | {'eng-' + h['collection'] for h in hadith_out.values()} | {'ara-nawawi', 'eng-nawawi'}),
        'numbering': 'Muslim: Fu\'ad \'Abd al-Baqi (upstream arabicnumber); others: upstream numbering',
        'collections': spec.COLLECTIONS,
    },
    'editorial': 'Transliterations, German meanings, lesson summaries and madhab notes (with their Arabic, Albanian, Italian and Turkish translations) are written by the SIRAJ team and are pending scholar review.',
    'checksums': checksums,
}
write('SOURCES.json', sources)
print('hadith', len(hadith_out), 'duas', len(duas), 'lessons', len(lessons), 'nawawi', len(nawawi), 'prophets', len(prophets))
