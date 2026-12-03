#!/usr/bin/env python3
"""Builds SIRAJ's bundled Quran assets from verified upstream sources.

The Quran text is NEVER generated or edited here: texts are copied verbatim
from the upstream files. The script only restructures them into compact JSON
and records SHA-256 checksums, which the app's tests verify.

Usage:  python3 tool/build_quran_assets.py <download-dir>
Sources:
  * Arabic Uthmani text + Tanzil transliteration: npm package quran-json@3.1.2
    (text from QuranEnc.com, transliteration from Tanzil.net)
  * Translations + structural metadata (juz, pages, sajdas):
    github.com/fawazahmed0/quran-api (editions sourced from Tanzil.net / QuranEnc.com)
"""
import hashlib, json, os, subprocess, sys, tarfile, urllib.request

SRC = sys.argv[1] if len(sys.argv) > 1 else 'build/quran_src'
OUT = os.path.join(os.path.dirname(__file__), '..', 'assets', 'quran')
API = 'https://raw.githubusercontent.com/fawazahmed0/quran-api/1'
TRANSLATIONS = {
    'de': ('deu-frankbubenheima', 'Frank Bubenheim & Nadeem Elyas', 'QuranEnc.com (german_bubenheim v1.1.0)'),
    'sq': ('sqi-sherifahmeti', 'Sherif Ahmeti', 'Tanzil.net'),
    'en': ('eng-rowwadtranslati', 'Rowwad Translation Center', 'QuranEnc.com (english_rwwad)'),
    'it': ('ita-hamzarobertopic', 'Hamza Roberto Piccardo', 'Tanzil.net'),
    'tr': ('tur-diyanetisleri', 'Diyanet İşleri', 'Tanzil.net'),
}

def sha(path):
    return hashlib.sha256(open(path, 'rb').read()).hexdigest()

def fetch(url, dest):
    if not os.path.exists(dest):
        urllib.request.urlretrieve(url, dest)
    return dest

def dump(obj, name):
    path = os.path.join(OUT, name)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w', encoding='utf-8') as f:
        json.dump(obj, f, ensure_ascii=False, separators=(',', ':'))
    return path

def main():
    os.makedirs(SRC, exist_ok=True)
    tgz = os.path.join(SRC, 'quran-json-3.1.2.tgz')
    if not os.path.exists(tgz):
        subprocess.check_call(['npm', 'pack', 'quran-json@3.1.2', '--pack-destination', SRC])
    qj = os.path.join(SRC, 'qj')
    if not os.path.exists(qj):
        with tarfile.open(tgz) as t:
            t.extractall(qj, filter='data')
    dist = os.path.join(qj, 'package', 'dist')
    arabic = json.load(open(os.path.join(dist, 'quran.json'), encoding='utf-8'))
    english_meta = json.load(open(os.path.join(dist, 'quran_en.json'), encoding='utf-8'))
    turkish_meta = json.load(open(os.path.join(dist, 'quran_tr.json'), encoding='utf-8'))
    info = json.load(open(fetch(f'{API}/info.min.json', os.path.join(SRC, 'info.json')), encoding='utf-8'))

    translit = []
    for n in range(1, 115):
        ch = json.load(open(os.path.join(dist, 'chapters', f'{n}.json'), encoding='utf-8'))
        translit.append([v['transliteration'] for v in ch['verses']])

    counts = [len(s['verses']) for s in arabic]
    assert len(arabic) == 114 and sum(counts) == 6236, 'unexpected Arabic text size'
    for s, c in zip(info['chapters'], counts):
        assert len(s['verses']) == c, f"verse count mismatch in surah {s['chapter']}"

    files = {}
    files['quran_uthmani.json'] = dump([[v['text'] for v in s['verses']] for s in arabic], 'quran_uthmani.json')
    files['transliteration_en.json'] = dump(translit, 'transliteration_en.json')

    sources = {
        'arabic': {'file': 'quran_uthmani.json', 'name': 'Uthmani (Hafs ʿan ʿĀṣim)',
                   'source': 'QuranEnc.com via npm quran-json@3.1.2', 'editable': False},
        'transliteration': {'file': 'transliteration_en.json', 'source': 'Tanzil.net (en.transliteration) via npm quran-json@3.1.2'},
        'translations': {},
    }
    for lang, (edition, author, origin) in TRANSLATIONS.items():
        raw = json.load(open(fetch(f'{API}/editions/{edition}.min.json', os.path.join(SRC, edition + '.json')), encoding='utf-8'))['quran']
        assert len(raw) == 6236, edition
        grouped = [[] for _ in range(114)]
        for v in raw:
            grouped[v['chapter'] - 1].append(v['text'])
        assert [len(g) for g in grouped] == counts, edition
        name = f'translations/{lang}.json'
        files[name] = dump(grouped, name)
        sources['translations'][lang] = {'file': name, 'translator': author, 'source': origin,
                                         'upstream': f'{API}/editions/{edition}.json'}

    meta = {
        'surahs': [{
            'n': s['id'], 'ar': s['name'], 'tl': s['transliteration'],
            'en': english_meta[i]['translation'], 'tr': turkish_meta[i]['translation'],
            'rev': s['type'], 'count': counts[i],
        } for i, s in enumerate(arabic)],
        'juz': [[r['start']['chapter'], r['start']['verse']] for r in info['juzs']['references']],
        'pages': [[r['start']['chapter'], r['start']['verse']] for r in info['pages']['references']],
        'sajdas': [[r['chapter'], r['verse'], r['obligatory']] for r in info['sajdas']['references']],
    }
    assert len(meta['juz']) == 30 and len(meta['pages']) == 604
    files['meta.json'] = dump(meta, 'meta.json')

    sources['checksums'] = {name: sha(path) for name, path in sorted(files.items())}
    dump(sources, 'SOURCES.json')
    print(json.dumps(sources['checksums'], indent=1))

if __name__ == '__main__':
    main()
