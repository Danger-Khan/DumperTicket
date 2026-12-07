# Dumper Ticket memory

Rules are in `CLAUDE.md`. This file keeps decisions and state that aren't obvious from the code. Session history: `../tools/CHANGES.md`.

## State (2026-12-04)

- Flutter scaffold: two entry points (`lib/main_engineer.dart`, `lib/main_operator.dart`), flavours `engineer` / `operator`.
- Shared core done with tests: QR signing, payloads, 5 checks + GPS checks, ticket chain, PIN, key store, theme, Pakistan time.
- Screens are placeholders (`TodoPage`) naming the design PNG to follow.
- Drift tables written; generated `*.g.dart` files come from `dart run build_runner build`.

## Decisions taken in code (owner may revise)

- QR protocol v1 as in `docs/04_qr_protocol.md`: exact-bytes signing, `sc` in trip, `n`+`op`+`sc` in receipt, 16-hex one-time code, plate check, raw QR + hash chain per ticket.
- App PIN is the app's own (PBKDF2, 100k rounds, lock-out after 5 wrong tries), because `local_auth` only offers the phone lock and fingerprint.
- Operator app keeps old engineer keys (`site_keys` table) so receipts still verify after an engineer phone change.
- Operator app stores a clock offset learned from receipts.

## Still open (ask the owner)

- The 12 unticked decisions in `docs/01_spec.md` → "Decisions to confirm".
- PDFs to Downloads on Android 6–9: add `WRITE_EXTERNAL_STORAGE maxSdkVersion=28`, or use the system "save as" picker.
- Urdu and Pashto strings in `lib/l10n/` are drafts: need a native speaker.

## 2026-12-04 (later)

- Core screens of both apps built (see `../tools/CHANGES.md` session 5). PDFs go through the Android share sheet, so no storage permission is used.
- Release APKs are signed with the debug key (trial only). Not yet built: GPS, backup/restore, Feature lab, fingerprint.

## 2026-12-07: version 0.2.0

- Two separate Play apps: **Dumper Operator** (`com.yameen.dumper.operator`) and **Dumper Site Engineer** (`com.yameen.dumper.engineer`), each with its own privacy page on danger-khan.github.io/dumper-ticket/.
- Built: GPS check (Off / Record / Enforce; operators rescan the site QR after a change), fingerprint, PIN change, backup/restore (unencrypted JSON, no keys or PIN), admin log, load and cost, record checks, weighbridge file import.
- Not built: offline KPK map (needs map data), ESP32 Bluetooth (needs hardware and library choice), notification backup reminder (in-app card instead), saved/reviewed flags.
- Urdu and Pashto strings are drafts. GPS, fingerprint, file picking and sharing are not yet tested on a real phone.
