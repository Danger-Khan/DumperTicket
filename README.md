<!-- Author::ImaadUllahKhanYameen -->
# Dumper Ticket

Two offline Android apps that record every dumper trip leaving a construction site, using signed QR codes instead of paper slips. Version **0.3.0**.

| App | Who uses it | What it does |
| --- | --- | --- |
| **Dumper Operator** | Drivers | Makes a signed trip QR and keeps the driver's own trips |
| **Dumper Site Engineer** | Site staff | Scans trip QRs, checks them, saves numbered tickets and makes reports |

<p>
  <img src="store/graphics/screens/operator/01_Main.png" width="200" alt="Operator home screen">
  <img src="store/graphics/screens/operator/02_OpTripQR.png" width="200" alt="Operator trip QR">
  <img src="store/graphics/screens/engineer_phone/02_ticket_saved.png" width="200" alt="Engineer: ticket saved">
  <img src="store/graphics/screens/engineer_phone/05_reports.png" width="200" alt="Engineer: reports">
</p>

## How a trip works

1. The operator shows a trip QR signed with an Ed25519 private key.
2. The engineer scans it at the site exit.
3. The app checks the signature, that the operator is active, the QR's age and time, and that its one-time code is new.
4. A ticket such as `STE-01` is saved. Numbering restarts each day.
5. The operator scans the engineer's receipt QR, so both phones hold the same ticket.

No server or internet connection is needed. Data stays on the phones unless the user shares or exports it.

## Features

- Daily, monthly and yearly PDF reports
- Optional GPS same-site check (off, record only, or enforce)
- App PIN and fingerprint
- Backup and restore, admin log, load and cost, record checks, weighbridge file import
- Home-screen widget showing today's trip count
- English, Urdu and Pashto

## Status

In testing, not yet on Google Play.

- Not built yet: offline KPK map and ESP32 Bluetooth sensors.
- Urdu and Pashto wording is a draft and needs a native speaker.
- GPS, fingerprint, file picking and sharing still need testing on a real phone.
- Backup files are not encrypted (they hold no keys or PIN).

## Build and test

Needs the Flutter SDK (stable) and the Android SDK.

```sh
flutter pub get
flutter test
flutter run --flavor engineer -t lib/main_engineer.dart
flutter run --flavor operator -t lib/main_operator.dart
```

After changing a database table, run `dart run build_runner build`.

Release bundles: `flutter build appbundle --flavor <engineer|operator> -t lib/main_<flavour>.dart`. Signing is read from `android/key.properties`, which is git-ignored; without it the build uses the debug key, which Google Play rejects.

**Keep it offline:** release builds must not declare `INTERNET`, `ACCESS_NETWORK_STATE` or `AD_ID`, and no analytics, ads or network SDK may be added.

## Repository layout

| Path | Contents |
| --- | --- |
| `lib/` | App code: `core/` (shared logic), `engineer/`, `operator/`, `shared/` |
| `test/` | Unit and flow tests |
| `android/` | Android project with the two flavours |
| [`docs/`](docs/) | [Specification](docs/01_spec.md), [store kit](docs/02_play_store_kit.md), [research pack](docs/03_research_and_beta_pack.md), [QR protocol](docs/04_qr_protocol.md) |
| [`design/`](design/) | Screen designs and colour themes |
| `store/` | Play listing text, graphics and privacy policy source |
| `samples/` | Example QR payloads |

## Privacy

[Site Engineer policy](https://danger-khan.github.io/dumper-ticket/site-privacy.html) · [Operator policy](https://danger-khan.github.io/dumper-ticket/operator-privacy.html)

## Licence and contact

All rights reserved; see [LICENSE](LICENSE). Bundled fonts (Inter, Noto) are under the [SIL Open Font License](assets/fonts/).

Engr. Imaad Ullah Khan Yameen, Peshawar, Pakistan · yameenimaad@gmail.com
