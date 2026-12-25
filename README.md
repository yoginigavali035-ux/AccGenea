# Genealogy application (Flutter)

Mobile client for the existing Genealogy backend (`Genealogy web1/server`). It
uses the same API and database as the website. See
[docs/API_MAPPING.md](docs/API_MAPPING.md) for every endpoint and model, and
[docs/SCREEN_AUDIT.md](docs/SCREEN_AUDIT.md) for what each screen uses.

## Run

The app uses the live backend, `https://genealogyapi.acczite.com`, set in
`lib/core/api_config.dart`: run it with `flutter run`, build it with
`flutter build apk`. To check a phone's connection, open
`https://genealogyapi.acczite.com/api/health` in its browser: it shows `{"ok":true}`.

To use a backend on your PC instead, start it with `npm run dev` in
`Genealogy web1/server` (port 5000) and pass its address:

| Device | Command |
|---|---|
| Phone on the same Wi-Fi as the PC | `flutter run --dart-define=API_BASE_URL=http://<PC address>:5000` |
| Android emulator | `flutter run --dart-define=API_BASE_URL=http://10.0.2.2:5000` |

Use an `https://` address for release builds. A browser build only works from
the origin set as `CLIENT_ORIGIN` on the server.

## Structure

- `lib/core` – configuration, HTTP client, session storage, errors
- `lib/models` – API data models
- `lib/repositories` – one class per backend route group
- `lib/state` – session and family tree state
- `lib/screens`, `lib/widgets` – user interface

## Test

`flutter test` runs the offline tests. To also test every endpoint and the main
screens against the real backend code on a temporary in-memory database:

```
node tool/test_backend.js "C:/Genealogy web1/server"
flutter test --dart-define=TEST_API_URL=http://localhost:5055
```

These tests create accounts, so never point `TEST_API_URL` at the real database.
