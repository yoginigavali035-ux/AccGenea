"""Makes the iPhone/iPad app icon and launch logo from the app's logo.

    python3 store_assets/apple/make_icons.py        (needs Pillow)
"""
import json
from pathlib import Path
from PIL import Image, ImageDraw

root = Path(__file__).resolve().parents[2]
assets = root / 'ios/Runner/Assets.xcassets'
logo = Image.open(root / 'assets/images/accgenea_logo.png').convert('RGB')

# The badge is a 1168 px circle at (33.5, 21) in the 1254 px file.
S = 4
mask = Image.new('L', (1168 * S, 1168 * S), 0)
ImageDraw.Draw(mask).ellipse((3 * S, 3 * S, 1165 * S, 1165 * S), fill=255)
badge = logo.crop((33, 21, 1201, 1189)).convert('RGBA')
badge.putalpha(mask.resize((1168, 1168), Image.LANCZOS))

# Same look as the Google Play icon. Apple refuses transparency, so RGB.
icon = Image.new('RGB', (1024, 1024), '#064E46')
b = badge.resize((960, 960), Image.LANCZOS)
icon.paste(b, (32, 32), b)
folder = assets / 'AppIcon.appiconset'
for i in json.loads((folder / 'Contents.json').read_text())['images']:
    px = round(float(i['size'].split('x')[0]) * int(i['scale'][0]))
    icon.resize((px, px), Image.LANCZOS).save(folder / i['filename'])

for scale, suffix in ((1, ''), (2, '@2x'), (3, '@3x')):
    badge.resize((270 * scale, 270 * scale), Image.LANCZOS).save(
        assets / f'LaunchImage.imageset/LaunchImage{suffix}.png', optimize=True)
