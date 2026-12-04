# Dumper Ticket

Dumper Ticket is a pair of offline Android apps for recording dumper trips at a construction site:

- **Dumper Ticket: Operator** — a simple app for drivers to create signed trip QR codes and view their own trips.
- **Dumper Ticket: Site Engineer** — an app for site staff to scan trip QR codes, run security checks and save numbered tickets.

The project is currently in the design and specification phase. Flutter application code has not been added yet.

## How the trip flow works

1. The operator creates a trip QR signed with an Ed25519 private key.
2. The engineer scans the QR at the site exit.
3. The engineer app validates the signature, operator status, trip age and one-time code.
4. The engineer app saves a ticket such as `STE-01`, `STE-02`, or `STE-100`.
5. The engineer displays a signed receipt QR.
6. The operator scans the receipt so both phones hold the same ticket record.

No server or internet connection is required. Records, PDFs and backups stay on the phones unless the user chooses to share or export them.

## Current project status

- Product specification complete
- Operator and engineer screens designed
- Play Store listing and release kit prepared
- Privacy policy and research/beta material prepared
- QR payload examples prepared
- Flutter project not yet created
- Android application code not yet implemented

## Planned stack

- Flutter Android applications
- Two Flutter flavours: `engineer` and `operator`
- Android SDK 23 minimum, SDK 36 target and compile SDK
- Ed25519 signing and verification
- Drift/SQLite local databases
- Offline ML Kit QR scanning
- Offline PDF generation
- Secure on-device storage for private keys

## Repository layout

| Path | Purpose |
| --- | --- |
| `CLAUDE.md` | Project context and working rules for AI assistants |
| `AGENTS.md` | Assistant context compatible with other coding tools |
| `.github/copilot-instructions.md` | Short GitHub Copilot instructions |
| `docs/01_spec.md` | Complete product specification |
| `docs/02_play_store_kit.md` | Listing copy, assets, permissions and release checklist |
| `docs/03_research_and_beta_pack.md` | Research paper draft and beta/consent materials |
| `design/README.md` | Screen index, themes and design file guidance |
| `design/png/` | PNG references for every screen |
| `design/preview/` | Browser-viewable HTML previews |
| `design/screens/` | Editable design-canvas sources |
| `store/graphics/` | Play Store icons, feature graphics and screenshots |
| `store/privacy-policy/index.html` | Public privacy policy page |
| `samples/qr_payloads.json` | Example registration, site, trip and receipt payloads |
| `guide/` | Older illustrated operator/user guide |

## Offline requirements

Release builds must not declare:

- `android.permission.INTERNET`
- `android.permission.ACCESS_NETWORK_STATE`
- `com.google.android.gms.permission.AD_ID`

Do not add analytics, advertising, crash reporting, cloud storage or any network SDK. The app must continue to work in airplane mode, including QR creation, scanning, local database writes and PDF reports.

## Review the designs

- Open [design/png/](/D:/Yameen/Apps/DumperTicket/design/png/) for screen references.
- Open [design/README.md](/D:/Yameen/Apps/DumperTicket/design/README.md) for the complete screen index and colour tokens.
- Open a file in [design/preview/](/D:/Yameen/Apps/DumperTicket/design/preview/) to preview a screen in a browser.

Screens are designed for a 390 x 844 phone and should remain usable up to a 560 px content width.

## Before implementation

Read [CLAUDE.md](/D:/Yameen/Apps/DumperTicket/CLAUDE.md) and [docs/01_spec.md](/D:/Yameen/Apps/DumperTicket/docs/01_spec.md) first.

Before creating the application, confirm the unresolved decisions in the specification, especially:

- GPS limits and Enforce-mode behaviour
- Site QR registration workflow
- Launch languages
- Bluetooth library choice
- App licence
- Store names and permanent package IDs

## Suggested build order

1. Create the Flutter project with `engineer` and `operator` flavours.
2. Add the offline manifests and signing configuration.
3. Implement signed QR payload models and all validation checks.
4. Add the Drift databases and secure key storage.
5. Build the Operator app.
6. Build the Site Engineer app.
7. Add translations and RTL layout.
8. Add dormant feature switches.
9. Test both phones in airplane mode.
10. Follow [docs/02_play_store_kit.md](/D:/Yameen/Apps/DumperTicket/docs/02_play_store_kit.md) for release preparation.

## Testing

The main test environment is two Android phones with airplane mode enabled. Test normal scans, duplicate scans, expired QR codes, wrong clocks, inactive operators, fake GPS, GPS refusal and no-GPS-fix behaviour.

For a 120-trip day, verify ticket numbering from `STE-100` onward and confirm that daily, monthly and yearly PDFs match the stored records.

## Owner and contact

Engr. Imaad Ullah Khan Yameen  
Peshawar, Khyber Pakhtunkhwa (KPK), Pakistan  
yameenimaad@gmail.com
