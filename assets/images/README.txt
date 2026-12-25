# Genealogy Application Image Assets

These are individually cropped PNG assets prepared from the supplied visual asset sheet.

## Included files
- `Tree.png` — golden family-tree logo (preserve this exact filename/capitalization).
- `family_illustration.png` — family illustration only.
- `login_background.png` — login page background.
- `botanical_decoration.png` is represented by `leaf_left.png` and `leaf_right.png`.
- Navigation, relationship, filter, generation, and decorative assets are included as separate PNGs.

## Flutter setup

Place the extracted `images` folder at:
`genealogy_application/assets/images/`

Add this to `pubspec.yaml` under `flutter:`:

```yaml
flutter:
  assets:
    - assets/images/
```

Then run:

```bash
flutter pub get
```

## Important
- Keep `Tree.png` as the logo filename.
- Keep `family_illustration.png` exclusively for the family illustration.
- These are visual PNG crops from a generated reference sheet. Review them in the app and replace any icon with a native Flutter icon where that gives better sharpness or accessibility.
- Do not use the complete asset sheet as a single UI image.
