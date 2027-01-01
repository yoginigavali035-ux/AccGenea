"""Makes the iPhone/iPad app icon and launch logo from the app's logo.

    python3 store_assets/apple/make_icons.py        (needs Pillow)
"""
import json
from pathlib import Path
from PIL import Image, ImageChops

IVORY = (253, 248, 240)  # splash_ivory on Android, and LaunchScreen.storyboard

root = Path(__file__).resolve().parents[2]
assets = root / 'ios/Runner/Assets.xcassets'
logo = Image.open(root / 'assets/images/vanshvaat_logo.png').convert('RGB')

# The logo's paper has a faint grain. Make it one flat ivory, so no edge shows.
r, g, b = ImageChops.difference(logo, Image.new('RGB', logo.size, IVORY)).split()
ink = ImageChops.lighter(ImageChops.lighter(r, g), b).point(lambda v: 255 if v > 10 else 0)
logo = Image.composite(logo, Image.new('RGB', logo.size, IVORY), ink)

# The icon leaves out the tagline (below y = 1052), too small to read, like the
# Android icon. Apple refuses transparency, so RGB.
art = logo.crop((130, 92, 1170, 1052))
width = 900
art = art.resize((width, round(art.height * width / art.width)), Image.LANCZOS)
icon = Image.new('RGB', (1024, 1024), IVORY)
icon.paste(art, ((1024 - art.width) // 2, (1024 - art.height) // 2))
folder = assets / 'AppIcon.appiconset'
for i in json.loads((folder / 'Contents.json').read_text())['images']:
    px = round(float(i['size'].split('x')[0]) * float(i['scale'][0]))
    icon.resize((px, px), Image.LANCZOS).save(folder / i['filename'])

for scale, suffix in ((1, ''), (2, '@2x'), (3, '@3x')):
    logo.resize((270 * scale, 270 * scale), Image.LANCZOS).save(
        assets / f'LaunchImage.imageset/LaunchImage{suffix}.png', optimize=True)
