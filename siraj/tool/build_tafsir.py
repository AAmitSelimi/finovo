"""Bundles selected tafsir editions verbatim as assets/tafsir/<id>.json.

Source: spa5k/tafsir_api (MIT, data from quran.com / QUL tarteel), pinned to a
release tag. Texts are copied unchanged (only whitespace at the ends trimmed).
Format: [[text or null per ayah] per surah]. In grouped commentaries the text
of several ayat sits on the first ayah of the group; the others are null.

Chosen editions are classical works (al-Jalalayn, 15th c.) or the
"al-Mukhtasar fi Tafsir al-Quran" of the Tafsir Center for Quranic Studies,
which is published for free distribution through QuranEnc.com.
Run: python3 tool/build_tafsir.py
"""
import hashlib, json, os, urllib.request
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TAG = 'v1.2.3'
BASE = f'https://raw.githubusercontent.com/spa5k/tafsir_api/{TAG}/tafsir'
CACHE = os.path.join(ROOT, 'build/content_src/tafsir')

EDITIONS = [
    # id, upstream slug, language, name, author
    ('jalalayn_ar', 'ar-tafsir-al-jalalayn', 'ar', 'Tafsir al-Jalalayn', 'Jalal ad-Din al-Mahalli & Jalal ad-Din as-Suyuti'),
    ('mukhtasar_ar', 'ar-tafsir-al-mukhtasar', 'ar', 'Al-Mukhtasar fi Tafsir al-Quran', 'Tafsir Center for Quranic Studies'),
    ('mukhtasar_en', 'en-tafsir-al-mukhtasar', 'en', 'Al-Mukhtasar in Interpreting the Noble Quran', 'Tafsir Center for Quranic Studies'),
    ('mukhtasar_it', 'italian-mokhtasar', 'it', 'Al-Mukhtasar (italiano)', 'Tafsir Center for Quranic Studies'),
    ('mukhtasar_tr', 'turkish-mokhtasar', 'tr', 'Al-Muhtasar (Türkçe)', 'Tafsir Center for Quranic Studies'),
]

meta = json.load(open(os.path.join(ROOT, 'assets/quran/meta.json'), encoding='utf-8'))
counts = [s['count'] for s in meta['surahs']]

def fetch(slug, s):
    p = os.path.join(CACHE, slug, f'{s}.json')
    if not os.path.exists(p):
        os.makedirs(os.path.dirname(p), exist_ok=True)
        urllib.request.urlretrieve(f'{BASE}/{slug}/{s}.json', p)
    return json.load(open(p, encoding='utf-8'))

os.makedirs(os.path.join(ROOT, 'assets/tafsir'), exist_ok=True)
src_path = os.path.join(ROOT, 'assets/quran/SOURCES.json')
src = json.load(open(src_path, encoding='utf-8'))
src['tafsir'] = {}
for eid, slug, lang, name, author in EDITIONS:
    with ThreadPoolExecutor(12) as ex:
        surahs = list(ex.map(lambda s: fetch(slug, s), range(1, 115)))
    out, n = [], 0
    for s, rows in enumerate(surahs, 1):
        col = [None] * counts[s - 1]
        for r in rows:
            assert r['surah'] == s and 1 <= r['ayah'] <= counts[s - 1], (slug, r['surah'], r['ayah'])
            t = r['text'].strip()
            if t:
                col[r['ayah'] - 1] = t
                n += 1
        out.append(col)
    assert out[0][0], slug
    path = os.path.join(ROOT, f'assets/tafsir/{eid}.json')
    with open(path, 'w', encoding='utf-8') as f:
        json.dump(out, f, ensure_ascii=False, separators=(',', ':'))
    src['tafsir'][eid] = {
        'file': f'../tafsir/{eid}.json', 'lang': lang, 'name': name, 'author': author,
        'source': f'quran.com / QUL (tarteel.ai) via github.com/spa5k/tafsir_api@{TAG} ({slug})',
        'sha256': hashlib.sha256(open(path, 'rb').read()).hexdigest(), 'ayahsWithText': n,
    }
    print(eid, n, os.path.getsize(path))
with open(src_path, 'w', encoding='utf-8') as f:
    json.dump(src, f, ensure_ascii=False, separators=(',', ':'))
