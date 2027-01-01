# VanshVaat store images

Everything is in `play/`. The people on the screens are made up.

| File | Where it goes in Play Console (Main store listing) |
|---|---|
| `app-icon-512.png` | App icon |
| `feature-graphic-1024x500.png` | Feature graphic |
| `phone_1080x1920/01…08_*.png` | Phone screenshots, in this order |
| `listing_text/*.txt` | App name, short and full description: English, Hindi, Marathi |
| `privacy-policy-draft.html` | Draft to check and publish on the website |

Answers for the other Play forms are in `docs/PLAY_STORE.md`.

To make the images again after a change to the app:

```
flutter test store_assets/play/shots/real_screens_test.dart
node store_assets/play/src/build.mjs
```

The scripts need Windows with Microsoft Edge. Headlines are in `play/src/build.mjs`, the
demo family is in `play/shots/real_screens_test.dart`. The headline font is Inter
(SIL Open Font Licence).
