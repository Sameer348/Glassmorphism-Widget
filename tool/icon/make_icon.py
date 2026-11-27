"""Generates Glassform's app icon in code (original artwork, no assets).

Two overlapping frosted-glass panes on the app's indigo -> violet -> pink
backdrop. Writes:
  - Android: legacy mipmaps, adaptive foreground/background (API 26+)
  - iOS: every size in AppIcon.appiconset (opaque, as the App Store requires)
  - tool/icon/icon_1024.png for store listings

Run from the project root:  python3 tool/icon/make_icon.py
"""
import json
import os

from PIL import Image, ImageChops, ImageDraw, ImageFilter

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
S = 1024  # master size


def lerp(a, b, t):
    return tuple(round(a[i] + (b[i] - a[i]) * t) for i in range(len(a)))


def backdrop(size):
    """Diagonal indigo -> violet -> pink, plus soft light blobs."""
    top, mid, end = (20, 18, 52), (88, 56, 190), (214, 92, 164)
    img = Image.new('RGB', (size, size))
    px = img.load()
    for y in range(size):
        for x in range(size):
            t = (x * 0.45 + y * 0.55) / size
            px[x, y] = lerp(top, mid, t / 0.6) if t < 0.6 else lerp(mid, end, (t - 0.6) / 0.4)
    glow = Image.new('RGB', (size, size), (0, 0, 0))
    d = ImageDraw.Draw(glow)
    d.ellipse([size * 0.55, size * 0.05, size * 1.05, size * 0.55], fill=(60, 140, 255))
    d.ellipse([size * -0.1, size * 0.6, size * 0.45, size * 1.15], fill=(255, 110, 190))
    glow = glow.filter(ImageFilter.GaussianBlur(size * 0.12))
    return ImageChops.screen(img, glow.point(lambda v: int(v * 0.55)))


def rounded(size, box, radius):
    mask = Image.new('L', (size, size), 0)
    ImageDraw.Draw(mask).rounded_rectangle(box, radius=radius, fill=255)
    return mask


def pane(base, box, radius, tint_alpha):
    """Frosted pane: blurred backdrop, white tint, sheen, edge highlight."""
    size = base.size[0]
    mask = rounded(size, box, radius)
    frosted = base.filter(ImageFilter.GaussianBlur(size * 0.03))
    white = Image.new('RGB', base.size, (255, 255, 255))
    frosted = Image.blend(frosted, white, tint_alpha)
    # Sheen from the top-left of the pane.
    sheen = Image.new('L', base.size, 0)
    x0, y0, x1, y1 = box
    sd = ImageDraw.Draw(sheen)
    for i in range(40):
        t = i / 40
        sd.polygon(
            [(x0, y0), (x0 + (x1 - x0) * (1 - t), y0), (x0, y0 + (y1 - y0) * (1 - t))],
            fill=int(70 * t),
        )
    sheen = ImageChops.multiply(sheen.filter(ImageFilter.GaussianBlur(size * 0.02)), mask)
    frosted = Image.composite(white, frosted, sheen)
    # Soft drop shadow under the pane.
    shadow = rounded(size, (x0 + size * 0.01, y0 + size * 0.025, x1 + size * 0.01, y1 + size * 0.025), radius)
    shadow = shadow.filter(ImageFilter.GaussianBlur(size * 0.03)).point(lambda v: int(v * 0.35))
    out = Image.composite(Image.new('RGB', base.size, (10, 6, 30)), base, shadow)
    out = Image.composite(frosted, out, mask)
    # Edge: thin white border, brighter at the top.
    edge = Image.new('L', base.size, 0)
    ImageDraw.Draw(edge).rounded_rectangle(box, radius=radius, outline=255, width=max(2, size // 160))
    fade = Image.linear_gradient('L').resize(base.size).point(lambda v: 255 - int(v * 0.6))
    edge = ImageChops.multiply(edge, fade)
    return Image.composite(white, out, edge.point(lambda v: int(v * 0.85)))


def artwork(size, scale=1.0, with_backdrop=True):
    """The panes; [scale] shrinks them toward the centre (adaptive safe zone)."""
    base = backdrop(size) if with_backdrop else Image.new('RGB', (size, size))
    c = size / 2

    def box(cx, cy, w, h):
        return (c + (cx - 0.5) * size * scale - w * size * scale / 2,
                c + (cy - 0.5) * size * scale - h * size * scale / 2,
                c + (cx - 0.5) * size * scale + w * size * scale / 2,
                c + (cy - 0.5) * size * scale + h * size * scale / 2)

    r = size * 0.11 * scale
    img = pane(base, box(0.42, 0.42, 0.46, 0.46), r, 0.22)
    img = pane(img, box(0.60, 0.60, 0.46, 0.46), r, 0.30)
    return img


def save(img, path, size):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    img.resize((size, size), Image.LANCZOS).save(path)


def main():
    master = artwork(S)
    master.save(os.path.join(ROOT, 'tool/icon/icon_1024.png'))

    # iOS: opaque RGB at every size listed in the icon set.
    iconset = os.path.join(ROOT, 'ios/Runner/Assets.xcassets/AppIcon.appiconset')
    contents = json.load(open(os.path.join(iconset, 'Contents.json')))
    for image in contents['images']:
        name = image.get('filename')
        if not name:
            continue
        points = float(image['size'].split('x')[0])
        scale = int(image['scale'].rstrip('x'))
        save(master, os.path.join(iconset, name), round(points * scale))

    # Android legacy + round icons.
    res = os.path.join(ROOT, 'android/app/src/main/res')
    densities = {'mdpi': 1, 'hdpi': 1.5, 'xhdpi': 2, 'xxhdpi': 3, 'xxxhdpi': 4}
    round_mask = Image.new('L', (S, S), 0)
    ImageDraw.Draw(round_mask).ellipse([0, 0, S, S], fill=255)
    round_icon = Image.new('RGBA', (S, S))
    round_icon.paste(master, mask=round_mask)
    # Adaptive layers: full-bleed backdrop + panes inside the 66% safe zone.
    background = backdrop(S)
    foreground_rgb = artwork(S, scale=0.78, with_backdrop=True)
    fg_mask = Image.new('L', (S, S), 0)
    # Foreground keeps only the panes; the backdrop comes from the background layer.
    diff = ImageChops.difference(foreground_rgb, background).convert('L').point(lambda v: 255 if v > 6 else 0)
    fg_mask = diff.filter(ImageFilter.MaxFilter(5))
    foreground = Image.new('RGBA', (S, S), (0, 0, 0, 0))
    foreground.paste(foreground_rgb, mask=fg_mask)
    for name, factor in densities.items():
        folder = os.path.join(res, f'mipmap-{name}')
        save(master, os.path.join(folder, 'ic_launcher.png'), round(48 * factor))
        save(round_icon, os.path.join(folder, 'ic_launcher_round.png'), round(48 * factor))
        save(foreground, os.path.join(folder, 'ic_launcher_foreground.png'), round(108 * factor))
        save(background, os.path.join(folder, 'ic_launcher_background.png'), round(108 * factor))
    print('icons written')


if __name__ == '__main__':
    main()
