"""App Store screenshots: iPhone 6.9" (1320x2868) and iPad 13" (2064x2752).

  flutter test store_assets/apple/shots/iphone_test.dart store_assets/apple/shots/ipad_test.dart
  python3 store_assets/apple/build.py        (needs Pillow)

Real app screens with a made-up family, under a headline. RGB, no alpha.
"""
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

HERE = Path(__file__).resolve().parent
FONTS = HERE.parent / 'play/src/fonts'
# Upload order: file name, small label, headline in two lines, app screen.
SHOTS = [
    ('01_family_tree', 'FAMILY TREE', 'Your whole family', 'in one tree', 'tree'),
    ('02_member', 'MEMBER PROFILE', 'Every relative', 'has a story', 'member'),
    ('03_add_relative', 'ADD RELATIVES', 'Grow your tree', 'step by step', 'add-relative'),
    ('04_vanshavali', 'VANSHAVALI', 'Your lineage,', 'by generation', 'vanshavali'),
    ('05_pdf', 'PRINT AND PDF', 'Print your', 'Vanshavali', 'pdf'),
    ('06_members_list', 'MEMBERS', 'Find anyone', 'in seconds', 'list'),
    ('07_requests', 'JOIN REQUESTS', 'You approve', 'who joins', 'requests'),
    ('08_languages', 'LANGUAGES', 'Use it in', 'your language', 'language'),
]
# size, screen width, screen top, headline size, label top, corner, bezel,
# raw pixels per point, status bar centre in points
DEVICES = {
    'iphone': ((1320, 2868), 1010, 640, 112, 150, 130, 24, 3, 33),
    'ipad': ((2064, 2752), 1620, 560, 116, 110, 56, 30, 2, 15),
}
GOLD = (236, 201, 107)


def font(weight, size):
    return ImageFont.truetype(str(FONTS / f'Inter-{weight}.ttf'), size)


def background(w, h):
    top, mid, low = (4, 53, 47), (6, 78, 70), (10, 92, 78)
    im = Image.new('RGB', (1, h))
    for y in range(h):
        t = y / h * 2
        a, b, k = (top, mid, t) if t < 1 else (mid, low, t - 1)
        im.putpixel((0, y), tuple(round(p + (q - p) * k) for p, q in zip(a, b)))
    return im.resize((w, h))


def status_bar(screen, dp, cy):
    """The clock and battery the test cannot draw, in the app's empty top inset."""
    d = ImageDraw.Draw(screen)
    y, side = cy * dp, (44 if cy > 20 else 20) * dp
    d.text((side, y), '9:41', font=font('SemiBold', (17 if cy > 20 else 13) * dp),
           fill='white', anchor='lm')
    x = screen.width - side
    d.rounded_rectangle((x - 25 * dp, y - 6 * dp, x, y + 6 * dp), 4 * dp, outline='white', width=dp)
    d.rounded_rectangle((x - 23 * dp, y - 4 * dp, x - 2 * dp, y + 4 * dp), 2 * dp, fill='white')
    for i in range(4):
        left = x - (50 - i * 5) * dp
        d.rectangle((left, y + (2 - i * 3) * dp, left + 3 * dp, y + 6 * dp), fill='white')


def rounded(size, radius):
    mask = Image.new('L', (size[0] * 2, size[1] * 2), 0)
    ImageDraw.Draw(mask).rounded_rectangle(
        (0, 0, size[0] * 2 - 1, size[1] * 2 - 1), radius * 2, fill=255)
    return mask.resize(size, Image.LANCZOS)


def make(job):
    device, (name, tag, line1, line2, raw) = job
    (w, h), sw, top, size, ty, radius, bezel, dp, cy = DEVICES[device]
    screen = Image.open(HERE / f'shots/{device}/{raw}.png').convert('RGB')
    status_bar(screen, dp, cy)
    screen = screen.resize((sw, round(screen.height * sw / screen.width)), Image.LANCZOS)
    im = background(w, h)
    d = ImageDraw.Draw(im)
    f = font('Bold', round(size * .32))
    half = d.textlength(tag, font=f) / 2 + size * .4
    d.rounded_rectangle((w / 2 - half, ty, w / 2 + half, ty + size * .72), size * .36,
                        outline=(121, 140, 88), width=3)
    d.text((w / 2, ty + size * .36), tag, font=f, fill=GOLD, anchor='mm')
    d.text((w / 2, ty + size * 1.1), line1, font=font('Bold', size), fill='white', anchor='mt')
    d.text((w / 2, ty + size * 2.25), line2, font=font('Bold', size), fill=GOLD, anchor='mt')
    x = (w - sw) // 2
    frame = (sw + 2 * bezel, screen.height + 2 * bezel)
    im.paste((10, 13, 12), (x - bezel, top - bezel), rounded(frame, radius + bezel))
    im.paste(screen, (x, top), rounded(screen.size, radius))
    out = HERE / f'{device}_{w}x{h}'
    out.mkdir(exist_ok=True)
    im.save(out / f'{name}.png', optimize=True)
    return f'{out.name}/{name}.png {im.size} {im.mode}'


if __name__ == '__main__':
    with ProcessPoolExecutor(4) as pool:
        for line in pool.map(make, [(d, s) for d in DEVICES for s in SHOTS]):
            print(line)
