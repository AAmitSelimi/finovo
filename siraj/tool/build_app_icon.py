"""Builds the Android launcher icons and web icons from design/icon/siraj_icon_source.png.

The source is the rounded-square SIRAJ icon on a black canvas. The black
corners are made transparent; adaptive icons get the artwork on a matching
dark-green background so launcher masks (circle, squircle) never show black.
Run: python3 tool/build_app_icon.py
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / 'design/icon/siraj_icon_source.png'
RES = ROOT / 'android/app/src/main/res'
BG = (24, 66, 40)  # dark green sampled from the icon background


def load():
    im = Image.open(SRC).convert('RGB')
    w, h = im.size
    # Bounding box of the icon (non-black pixels).
    gray = im.convert('L').point(lambda v: 255 if v > 18 else 0)
    box = gray.getbbox()
    im = im.crop(box)
    w, h = im.size
    # Rounded-square alpha matching the artwork, slightly inset to drop dark fringes.
    scale = 4
    mask = Image.new('L', (w * scale, h * scale), 0)
    inset = int(0.006 * w * scale)
    ImageDraw.Draw(mask).rounded_rectangle(
        (inset, inset, w * scale - inset, h * scale - inset), radius=int(0.2 * w * scale), fill=255)
    mask = mask.resize((w, h), Image.LANCZOS).filter(ImageFilter.GaussianBlur(0.6))
    out = im.convert('RGBA')
    out.putalpha(mask)
    return out


def on_canvas(icon, size, fraction, bg):
    canvas = Image.new('RGBA', (size, size), bg + (255,) if bg else (0, 0, 0, 0))
    s = round(size * fraction)
    ic = icon.resize((s, s), Image.LANCZOS)
    canvas.alpha_composite(ic, ((size - s) // 2, (size - s) // 2))
    return canvas


def main():
    icon = load()
    legacy = {'mdpi': 48, 'hdpi': 72, 'xhdpi': 96, 'xxhdpi': 144, 'xxxhdpi': 192}
    for d, px in legacy.items():
        on_canvas(icon, px, 1.0, None).save(RES / f'mipmap-{d}/ic_launcher.png', optimize=True)
        # Adaptive foreground: 108dp canvas, visible window 72dp. At 53 % the whole
        # rounded square (corner radius 20 %) stays inside even a circular mask,
        # so nothing of the artwork is cut off.
        fg = round(px * 108 / 48)
        on_canvas(icon, fg, 0.53, BG).save(RES / f'mipmap-{d}/ic_launcher_foreground.png', optimize=True)
    anydpi = RES / 'mipmap-anydpi-v26'
    anydpi.mkdir(exist_ok=True)
    (anydpi / 'ic_launcher.xml').write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
        '    <background android:drawable="@color/ic_launcher_background"/>\n'
        '    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>\n'
        '</adaptive-icon>\n')
    values = RES / 'values'
    values.mkdir(exist_ok=True)
    (values / 'ic_launcher_background.xml').write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n'
        f'    <color name="ic_launcher_background">#{BG[0]:02X}{BG[1]:02X}{BG[2]:02X}</color>\n'
        '</resources>\n')
    web = ROOT / 'web'
    for px in (192, 512):
        on_canvas(icon, px, 1.0, None).save(web / f'icons/Icon-{px}.png', optimize=True)
        on_canvas(icon, px, 0.64, BG).save(web / f'icons/Icon-maskable-{px}.png', optimize=True)
    on_canvas(icon, 32, 1.0, None).save(web / 'favicon.png', optimize=True)


if __name__ == '__main__':
    main()
