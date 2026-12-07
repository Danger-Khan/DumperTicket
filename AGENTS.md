# Dumper Ticket — project context for AI assistants

Read this file first. It summarises everything decided so far in the design phase (done in a Claude.ai chat, December 2026). The full details are in `docs/`, and every screen is in `design/`.

Owner: Engr. Imaad Ullah Khan Yameen, Peshawar, Khyber Pakhtunkhwa (KPK), Pakistan · yameenimaad@gmail.com

## What the product is

Two offline Android apps that record every dumper (dump truck) trip leaving a construction site:

- **Dumper Operator app**: one per driver, with many per site. For each trip it makes a **signed QR code**.
- **Site Engineer app**: one per site. At the site exit it **scans the trip QR**, runs 5 checks and saves a numbered ticket (STE-01, STE-02 … restarting daily; STE-100 and up after 99). It then shows a **receipt QR** that the operator scans, so both phones hold the same ticket.

Both apps keep records on the phone (daily, with full history) and make daily, monthly and yearly **PDF reports**. **No internet is used at any step.**

## Current status

- Design phase finished: spec, all screens, store kit, privacy policy and research pack.
- **Build order steps 1–2 done (2026-12-04):** Flutter project with two flavours, manifest rules, shared core with 17 passing unit tests, drift tables, theme, translations. Screens are placeholders. Next: step 3–4 (databases wired in, Operator app screens). See `MEMORY.md`.
- `docs/01_spec.md` has a "Decisions to confirm" list; unticked items are still open.

## Folder map

| Path | What it is |
| --- | --- |
| `docs/01_spec.md` | Full product spec: flow, QR protocol, checks, GPS, dormant features, permissions, data tables, QR formats, edge cases, packages, test plan, launch checklist, decisions |
| `docs/02_play_store_kit.md` | Google Play listing text, data safety answers, permissions, rating, closed test plan, release checklist |
| `docs/03_research_and_beta_pack.md` | Paper draft (IMRaD), beta protocol, metrics, consent form, data plan, company pilot terms, 29 references |
| `design/README.md` | Screen index, colour themes (tokens) and how the design files work |
| `design/png/` | Picture of every screen; use these as the visual reference when building widgets |
| `design/preview/` | Each screen as plain HTML (open in a browser) |
| `design/screens/` | Design-canvas source (`.dc.html`) with `{{c.token}}` colours |
| `store/graphics/` | Play Store icons, feature graphics and screenshots |
| `store/privacy-policy/index.html` | Privacy policy web page (to host publicly, e.g. GitHub Pages) |
| `samples/qr_payloads.json` | Example registration, site, trip and receipt QR payloads |
| `guide/` | Older illustrated user guide PDF (made before the operator app was simplified) |

## Rules that must not be broken

1. **Fully offline.** Release builds declare **no INTERNET permission**. Remove it with `tools:node="remove"`, together with ACCESS_NETWORK_STATE and AD_ID. The Play data safety answer "No data collected" depends on this, because ML Kit would otherwise send diagnostics.
2. **Everything is in the Site Engineer app.** The Operator app stays tiny: Trip QR, today's trips, "PDF of all my trips", Settings, and an **In site / Off site** sign only when GPS is on. It has **no map, no load or cost figures, no analysis, no theme picker and no extra details.** Its users are often low-wage and may not read well.
3. **Operator UI:** one big action per screen, an icon on every button, text **18 px or larger**, and the only numbers are ticket numbers, exit times and trip counts. Pashto and Urdu come first, with English as a choice. Mirror the layout for right-to-left, but QR codes, ticket numbers and plates stay left-to-right.
4. **Dormant features ship OFF**, behind a `feature_switches` table, and are turned on per site in Engineer → Admin → Feature lab:
   - GPS same-site check: Off / Record only / Enforce
   - Offline KPK map
   - Load and cost
   - Record checks ("falsehood analysis")
   - Sensors: ESP32 over Bluetooth LE, or telemetry/weighbridge file import
5. **Permissions are asked only when a feature is first used.** The app's own pop-up comes first (Continue / Not now), then Android's dialog. There is no storage permission: PDFs go to Downloads via the media store, and backups use the system file picker.
6. **Each operator is fixed to one dumper plate**; only the engineer can change it.
7. **Private keys** live in secure storage only, never in the database or backup files.

## QR protocol (summary; details in spec, "QR code and authentication" and "QR formats")

- Signatures use **Ed25519**. QR payloads are short JSON with `v` (version) and `t` (type), signed over every field except `sig`. Times use the `+05:00` offset.
- **Registration QR** (operator → engineer, once): operator ID, name, plate, public key.
- **Site QR** (engineer → operator, once): site code and name, exit point, radius, engineer public key.
- **Trip QR** (operator → engineer, each trip): op ID, plate, time, one-time code `n`, plus GPS fields only when GPS is on.
- **Receipt QR** (engineer → operator): ticket no., plate, exit time, signed by the site key.
- **5 checks on every scan:**
  1. Signature is valid.
  2. Operator is registered and active.
  3. QR is less than 5 minutes old.
  4. The one-time code has never been seen before.
  5. The QR's time is no more than 2 minutes ahead of the scan time.
- Two extra GPS checks apply only in Enforce mode: site area 150 m, phones within 100 m, accuracy ±50 m, mock location rejected.
- A failed scan saves no ticket and is logged in `failed_scans`.

## Planned tech stack

- **Flutter**, Android first. One project, **two flavours**: `engineer` and `operator`, with entry points `lib/main_engineer.dart` and `lib/main_operator.dart`.
- **Package IDs:** `com.yameen.dumper.engineer` / `.operator` (chosen 7 Dec 2026). These are permanent after the first Play upload.
- **SDK levels:** targetSdk and compileSdk 36 (Android 16); minSdk 23.
- **Packages:**

| Need | Package |
| --- | --- |
| QR scanning | `mobile_scanner` (bundled ML Kit, offline) |
| QR drawing | `qr_flutter` |
| Signing | `cryptography` + `cryptography_flutter` |
| Database | `drift` (SQLite) |
| Keys | `flutter_secure_storage` |
| PIN and fingerprint | `local_auth` |
| PDFs | `pdf` + `printing`, with bundled fonts (no PdfGoogleFonts) and Noto Nastaliq Urdu for Urdu |
| Files and sharing | `path_provider`, `share_plus` |
| Location | `geolocator` (`isMocked`) |
| Translations | `flutter_localizations`, `intl` |
| Maps (dormant) | `flutter_map` + an MBTiles vector-tiles plugin (MIT); avoid GPL-3 tile caching |
| Bluetooth (dormant) | `flutter_blue_plus` **1.x** (BSD-3) or another free option; **not 2.x**, which needs a paid licence for company use |

- **Backup reminder:** WorkManager (inexact), daily at 18:00.
- Check every package's latest version on pub.dev before adding it.

## Data tables (from the spec)

| App | Tables |
| --- | --- |
| Engineer | `site`, `operators`, `tickets`, `failed_scans`, `settings`, `loads`, `sensor_devices`, `telemetry_rows`, `flags`, `feature_switches` |
| Operator | `my_profile`, `my_trips`, `settings` |

Exact columns are in `docs/01_spec.md` under "Data tables".

## Screens and navigation

| App | Bottom tabs |
| --- | --- |
| Operator | Home · My trips · Settings |
| Engineer | Home · Operators · Reports · Admin · Settings |

The theme tokens and hex values are in `design/README.md`. Night blue is the default. Use `design/png/*.png` as the source of truth for layout and wording. Every screen is responsive, with content up to 560 px wide.

## Open decisions (ask the owner; don't assume)

- Operator app languages at launch: Pashto + Urdu + English is proposed.
- Operator app has one fixed look (Night blue) with no theme picker.
- App licence: proprietary for now, with open core as a later option.
- Bluetooth library choice.
- Multi-site admin view: proposed to leave out of v1.
- GPS limits, Enforce-mode behaviour with no GPS fix, and the site-QR step.
- Store names and package IDs: confirm before the first upload.

## Suggested build order

1. Create the Flutter project with the two flavours, app names and icons (from `store/graphics/icons/*.svg`), plus the manifest rules (no INTERNET).
2. Build the shared core: QR payload models, Ed25519 sign/verify, one-time codes and the 5 checks, with **unit tests for every check and every edge case** in the spec.
3. Add drift databases for both apps.
4. Build the Operator app: setup, registration QR, site-QR scan, PIN/fingerprint, Home, Trip QR, receipt scan, My trips, PDF of all trips, Settings.
5. Build the Engineer app: setup, register operator, scan exit QR, ticket saved/rejected, receipt QR, Operators, Tickets, Reports (day/month/year PDFs), Admin, backup/restore, Settings, themes.
6. Add translations (English/Urdu, plus Pashto for the operator) and right-to-left layout.
7. Add the Feature lab and dormant modules behind switches, all Off by default.
8. Release setup and the closed test, following `docs/02_play_store_kit.md`.

Test with both phones in airplane mode. The spec's test plan lists every case.

## Working rules for assistants

- Keep the apps offline. Never add analytics, crash reporting, ads or any network SDK.
- Every source file starts with the comment `// Author::ImaadUllahKhanYameen` (`<!-- -->` in XML/HTML, `#` in YAML). Generated `*.g.dart` and `lib/l10n/app_localizations*.dart` are skipped.
- Code layout: `lib/core/` (shared, pure, unit-tested), `lib/engineer/`, `lib/operator/`, `lib/shared/`. Flutter SDK: `../tools/flutter`. Run `flutter test` after any change to `lib/core/`.
- The exact QR byte format is `docs/04_qr_protocol.md`; keep it and `lib/core/qr/` in step.
- If a change alters a decision, update the matching section in `docs/` as well.
- Write user-facing text in plain, short words, and keep the operator app minimal.
- Online versions of the docs and the design canvas exist on claude.ai (owner login needed); see `README.md`.
