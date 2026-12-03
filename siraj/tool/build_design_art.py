#!/usr/bin/env python3
"""Cuts the illustrations out of the three SIRAJ design references
(design/references/*.jpeg, the owner's own mock-ups) and writes them as WebP
with soft transparent edges to assets/images/art/.

Mock-up UI (bell / gear buttons, labels) is painted out with OpenCV inpainting.
Requires: pillow, opencv-python-headless, numpy.
"""
import pathlib
import cv2
import numpy as np
from PIL import Image

root = pathlib.Path(__file__).resolve().parent.parent
src = root / 'design' / 'references'
out = root / 'assets' / 'images' / 'art'
out.mkdir(parents=True, exist_ok=True)

# Mock-up UI to paint out, in reference coordinates: circles (cx, cy, r) and rects.
REMOVE = {
    'heritage': {'circles': [(813, 115, 44), (912, 115, 44)], 'rects': []},
    'night': {'circles': [(768, 135, 42), (866, 135, 42)], 'rects': []},
    'natural': {'circles': [(782, 113, 34), (872, 113, 32)], 'rects': [(180, 772, 240, 820)]},
}

# name: (reference, crop box, feather px per side (left, top, right, bottom))
CROPS = {
    'heritage_header': ('heritage', (545, 62, 1005, 372), (70, 30, 10, 60)),
    'heritage_branch': ('heritage', (0, 92, 250, 282), (0, 10, 50, 40)),
    'heritage_lantern': ('heritage', (600, 384, 892, 546), (60, 0, 30, 0)),
    'heritage_quran': ('heritage', (48, 684, 380, 856), (0, 0, 60, 0)),
    'heritage_tree': ('heritage', (765, 890, 980, 1130), (60, 30, 0, 20)),
    'night_header': ('night', (488, 72, 925, 372), (70, 20, 10, 70)),
    'night_lantern': ('night', (114, 650, 232, 906), (0, 20, 40, 20)),
    'night_quran': ('night', (116, 938, 288, 1050), (0, 10, 30, 30)),
    'night_tasbih': ('night', (532, 948, 688, 1112), (10, 10, 40, 20)),
    'natural_header': ('natural', (560, 95, 941, 352), (70, 20, 0, 60)),
    'natural_mosque': ('natural', (24, 364, 318, 566), (0, 0, 40, 30)),
    'natural_quran': ('natural', (26, 766, 248, 984), (0, 10, 40, 20)),
}

def cleaned(theme):
    img = cv2.imread(str(src / f'{theme}.jpeg'))
    mask = np.zeros(img.shape[:2], np.uint8)
    for cx, cy, r in REMOVE[theme]['circles']:
        cv2.circle(mask, (cx, cy), r, 255, -1)
    for x0, y0, x1, y1 in REMOVE[theme]['rects']:
        cv2.rectangle(mask, (x0, y0), (x1, y1), 255, -1)
    if mask.any():
        img = cv2.inpaint(img, mask, 9, cv2.INPAINT_TELEA)
    return Image.fromarray(cv2.cvtColor(img, cv2.COLOR_BGR2RGB))

cache = {}
for name, (theme, box, (fl, ft, fr, fb)) in CROPS.items():
    if theme not in cache:
        cache[theme] = cleaned(theme)
    im = cache[theme].crop(box).convert('RGBA')
    w, h = im.size
    a = np.ones((h, w), np.float32)
    xs = np.arange(w, dtype=np.float32)
    ys = np.arange(h, dtype=np.float32)
    def ramp(d, f):
        return np.clip(d / f, 0, 1) if f else np.ones_like(d)
    ax = ramp(xs, fl) * ramp(w - 1 - xs, fr)
    ay = ramp(ys, ft) * ramp(h - 1 - ys, fb)
    a = np.outer(ay, ax)
    a = a * a * (3 - 2 * a)  # smoothstep
    arr = np.array(im)
    arr[..., 3] = (a * 255).astype(np.uint8)
    Image.fromarray(arr).save(out / f'{name}.webp', 'WEBP', quality=88, method=6)
    print(f'{name}.webp {w}x{h}')
