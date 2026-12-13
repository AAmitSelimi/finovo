#!/usr/bin/env python3
"""Builds the Google Play listing graphics into store/.

Inputs: raw app screenshots rendered from the real app by
  STORE_DIR=<dir> flutter test test/store_screenshots_test.dart
Run:    python3 tool/build_store_assets.py <dir>

Outputs (store/):
  icon-512.png                      Play Store icon, 512x512, no transparency
  feature-graphic.png               1024x500
  phone/<lang>/<n>.png              1080x1920 screenshots with caption
The captions are in CAPTIONS below; they only describe what the screen shows.
"""
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

sys.path.insert(0, str(Path(__file__).resolve().parent))
import build_app_icon as icon_tool  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / 'store'
FONTS = ROOT / 'assets/fonts'
GREEN = (24, 66, 40)
GREEN_DARK = (14, 40, 24)
GOLD = (214, 170, 92)
CREAM = (247, 243, 234)
# Background (top, bottom) per app theme; the app theme of each shot is in
# THEMES and must match _themes in test/store_screenshots_test.dart.
BACKGROUNDS = {
    'natural': (GREEN, GREEN_DARK),
    'night': ((40, 36, 98), (14, 16, 48)),
    'heritage': ((150, 80, 52), (88, 42, 24)),
}
THEMES = ['natural', 'night', 'heritage', 'natural', 'night', 'heritage', 'natural', 'night']

CAPTIONS = {
    'de': [
        ('Dein Tag auf einen Blick', 'In drei Designs: Natural, Nacht und Heritage'),
        ('Der ganze Quran', 'Uthmani-Text mit Übersetzung, Umschrift und Rezitation'),
        ('Gebetszeiten für deinen Ort', 'Auf dem Gerät berechnet – auch ohne Internet'),
        ('Beten lernen, Schritt für Schritt', 'Von Fajr bis Isha – jeder Schritt mit Text und Quelle'),
        ('Duas & Dhikr mit Quelle', 'Arabisch, Umschrift und Bedeutung – mit Hadith-Angabe'),
        ('Tafsir nebeneinander lesen', 'Anerkannte Tafsir-Ausgaben zu jedem Vers'),
        ('Deine Daten bleiben bei dir', 'Kein Tracking, keine Werbung. Export und Löschen jederzeit'),
        ('SIRAJ Pro – optional', 'Zusätzliche Hifz-Werkzeuge im Abo. Alles andere bleibt kostenlos'),
    ],
    'en': [
        ('Your day at a glance', 'In three designs: Natural, Night and Heritage'),
        ('The complete Quran', 'Uthmani text with translation, transliteration and recitation'),
        ('Prayer times for your place', 'Calculated on your device – works offline'),
        ('Learn to pray, step by step', 'From Fajr to Isha – every step with text and source'),
        ('Duas & dhikr with sources', 'Arabic, transliteration and meaning – with hadith reference'),
        ('Read tafsir side by side', 'Recognised tafsir editions for every verse'),
        ('Your data stays with you', 'No tracking, no ads. Export or delete at any time'),
        ('SIRAJ Pro – optional', 'Extra hifz tools by subscription. Everything else stays free'),
    ],
}
FEATURE = {
    'de': 'Dein islamischer Begleiter im Alltag.',
    'en': 'Your Islamic companion for every day.',
}


def font(name, size, weight):
    f = ImageFont.truetype(str(FONTS / name), size)
    f.set_variation_by_name(weight)
    return f


def wrap(draw, text, fnt, width):
    lines, line = [], ''
    for word in text.split():
        test = (line + ' ' + word).strip()
        if draw.textlength(test, font=fnt) <= width:
            line = test
        else:
            lines.append(line)
            line = word
    lines.append(line)
    return lines


def background(w, h, theme='natural'):
    top, bottom = BACKGROUNDS[theme]
    bg = Image.new('RGB', (w, h), top)
    px = bg.load()
    for y in range(h):
        t = y / (h - 1)
        c = tuple(round(top[i] + (bottom[i] - top[i]) * t) for i in range(3))
        for x in range(w):
            px[x, y] = c
    return bg


def phone_shot(raw: Path, title: str, sub: str, out: Path, theme='natural'):
    W, H = 1080, 1920
    img = background(W, H, theme)
    d = ImageDraw.Draw(img)
    ft = font('CormorantGaramond-Variable.ttf', 84, b'Bold')
    fs = font('NunitoSans-Variable.ttf', 40, b'Regular')
    y = 96
    for line in wrap(d, title, ft, W - 140):
        d.text((W // 2, y), line, font=ft, fill=CREAM, anchor='ma')
        y += 92
    d.line((W // 2 - 50, y + 14, W // 2 + 50, y + 14), fill=GOLD, width=4)
    y += 44
    for line in wrap(d, sub, fs, W - 160):
        d.text((W // 2, y), line, font=fs, fill=(220, 230, 222), anchor='ma')
        y += 52
    top = max(y + 40, 400)
    if isinstance(raw, (list, tuple)):
        # Three designs side by side: left and right lower, centre in front.
        left, centre, right = raw
        h = 1320  # ~607 px wide each; the sides show their outer halves
        y0 = top + 40
        for p, cx in ((left, 300), (right, W - 300)):
            framed(img, p, cx, y0 + 110, h - 160)
        framed(img, centre, W // 2, y0, h)
    else:
        framed(img, raw, W // 2, top, H - top - 60, max_w=W - 120)
    out.parent.mkdir(parents=True, exist_ok=True)
    img.save(out, optimize=True)


def framed(img, raw, cx, top, avail_h, max_w=None):
    """Pastes a screenshot centred at cx with phone frame and shadow."""
    W, H = img.size
    shot = Image.open(raw).convert('RGB')
    scale = avail_h / shot.height
    sw, sh = round(shot.width * scale), avail_h
    if max_w and sw > max_w:
        sw = max_w
        sh = round(shot.height * sw / shot.width)
    shot = shot.resize((sw, sh), Image.LANCZOS)
    x = cx - sw // 2
    r = max(24, round(46 * sw / 960))
    mask = Image.new('L', (sw, sh), 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, sw - 1, sh - 1), radius=r, fill=255)
    shadow = Image.new('L', (W, H), 0)
    ImageDraw.Draw(shadow).rounded_rectangle((x - 4, top + 14, x + sw + 4, top + sh + 22), radius=r, fill=150)
    shadow = shadow.filter(ImageFilter.GaussianBlur(22))
    img.paste((4, 20, 10), (0, 0), shadow)
    d = ImageDraw.Draw(img)
    d.rounded_rectangle((x - 10, top - 10, x + sw + 10, top + sh + 10), radius=r + 10, fill=(18, 22, 20))
    img.paste(shot, (x, top), mask)


def feature_graphic(lang: str, out: Path):
    W, H = 1024, 500
    img = background(W, H)
    art = icon_tool.on_canvas(icon_tool.load(), 300, 1.0, None)
    img.paste(art, (90, (H - 300) // 2), art)
    d = ImageDraw.Draw(img)
    d.text((450, 150), 'SIRAJ', font=font('CormorantGaramond-Variable.ttf', 150, b'Bold'), fill=CREAM)
    d.line((456, 318, 560, 318), fill=GOLD, width=5)
    fs = font('NunitoSans-Variable.ttf', 36, b'Regular')
    y = 340
    for line in wrap(d, FEATURE[lang], fs, 520):
        d.text((456, y), line, font=fs, fill=(220, 230, 222))
        y += 46
    img.save(out, optimize=True)


def main():
    raw = Path(sys.argv[1])
    OUT.mkdir(exist_ok=True)
    play_icon = icon_tool.on_canvas(icon_tool.load(), 512, 1.0, icon_tool.BG).convert('RGB')
    play_icon.save(OUT / 'icon-512.png', optimize=True)
    for lang, caps in CAPTIONS.items():
        shots = sorted(raw.glob(f'{lang}_[0-9]_*.png'))
        if len(shots) != len(caps):
            raise SystemExit(f'{lang}: expected {len(caps)} screenshots, found {len(shots)}')
        shots[0] = (raw / f'{lang}_x_home_night.png', shots[0], raw / f'{lang}_x_home_heritage.png')
        for i, (p, (title, sub)) in enumerate(zip(shots, caps), start=1):
            phone_shot(p, title, sub, OUT / 'phone' / lang / f'{i}.png', THEMES[i - 1])
        feature_graphic(lang, OUT / f'feature-graphic-{lang}.png')
    print('wrote', OUT)


if __name__ == '__main__':
    main()
