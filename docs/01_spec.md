# Dumper Ticketing App — Spec

2026-12-02 · Danger Khan

## Overview

Two offline phone apps record every dumper trip as it leaves the site. The Dumper Operator app generates a signed QR code for each trip. The Site Engineer app scans that code at the site exit and saves a ticket.

Both apps keep every ticket on the phone, grouped by day, and export daily, monthly and yearly PDF reports. A GPS same-site check is built in but switched off for now; an admin can turn it on later. No internet is needed at any step.

## Users and roles

The site engineer holds the full record for the site; each operator holds only their own trips.

|  | Site Engineer app | Dumper Operator app |
| --- | --- | --- |
| How many | One per site | One per operator |
| Main job | Scan QR codes at the site exit and create tickets | Generate a QR code for each trip |
| Sees | All tickets for the site | Own tickets only |
| Registers | Operators and their dumper plates | Own details once, at first setup |
| PDF reports | Whole site: daily, monthly, yearly | Own trips: daily, monthly, yearly |
| GPS | When GPS is on: sets the site area, reads own GPS at each scan | When GPS is on: puts own GPS inside each trip QR |

Each operator is fixed to one dumper plate. The plate is set when the operator is registered, and only the site engineer can change it.

## Settings and Admin tabs

The operator app gets a Settings tab; the engineer app gets Settings and Admin tabs, and every Admin change asks for the engineer's PIN.

| App | Bottom tabs |
| --- | --- |
| Operator | Home · My trips · Settings |
| Engineer | Home · Operators · Reports · Admin · Settings |

**Settings (both apps)**, for the person holding the phone:

- Theme (4 themes, Site Engineer app only) and language (English and Urdu; the Operator app adds Pashto)
- Change PIN; fingerprint on or off
- My details: name, ID and plate (read-only on the operator app)
- Help: this user guide and the app version; privacy policy and licences
- Operator app only: register this phone again, which makes a new key

**Admin (engineer app only)**, for the site rules:

| Setting | Default |
| --- | --- |
| Site name and ticket code | Site A · STE |
| QR valid for | 5 minutes |
| Clock tolerance | 2 minutes |
| GPS same-site check | Off (other choices: Record only, Enforce) |
| Site area and distance limit | 150 m · 100 m, used only when GPS is on |
| Daily backup reminder | 18:00 |
| Backup and restore | Export now, restore from a file |
| Failed-scan log | View and export |

Each Admin change is saved in a change log with its time, so the records show when a rule changed.

## Feature split by app

Every feature lives in the Site Engineer app. The Dumper Operator app stays deliberately small: trips, a PDF of its own trips, and an in-site / off-site sign when GPS is on.

| Feature | Site Engineer app | Dumper Operator app |
| --- | --- | --- |
| Trip QR and receipt | Scans the QR, shows the receipt | Makes the QR, scans the receipt |
| 5 safety checks | Runs them | — |
| Records and PDFs | Whole site: day, month, year | Own trips only: today and a PDF of all trips |
| GPS same-site check | Off / Record only / Enforce, site area, distances | Only a sign: In site or Off site, when GPS is on |
| Offline KPK map | Site area and ticket points on an offline OpenStreetMap | — |
| Load and cost | Load per trip, cost, totals and analysis | — |
| Falsehood analysis | Flags and risk score per operator | — |
| Sensors | ESP32 over Bluetooth, telemetry files | — |
| Admin and Feature lab | All site rules and dormant switches | — |
| Themes | 4 themes | One fixed high-contrast look |
| Languages | English, Urdu | Pashto, Urdu, English |

## Operator app: simple by design

Many operators earn low wages and some cannot read well, so the operator app is built to work with almost no reading.

- One big action per screen, with a picture on every button
- Colour and a sound or vibration say "done" or "try again", not just words
- Text at least 18 px; the only numbers are ticket numbers, exit times and trip counts
- Pashto and Urdu first, English as a choice
- No map, no load or cost figures, no analysis, no theme picker
- Settings hold only language, PIN, help, and the privacy policy and licences

## Ticket flow

The QR is scanned once per trip, at the site exit, and a ticket is saved only if every check passes.

![ticket flow at the site exit · 6 steps, 1 check](img/ticket_flow.png)

Steps 5 and 6 send the ticket number and exit time back to the operator's phone without internet.

## QR code and authentication

Each trip QR is signed on the operator's phone, so the engineer app can prove it is genuine without internet.

**What the QR holds**

| Item | Example | Purpose |
| --- | --- | --- |
| Operator ID | OP-014 | Identifies the operator |
| Operator name | Gul Khan | Printed on the ticket |
| Dumper plate | LES-4521 | Fixed to this operator |
| Generated time | 02-12-2026 12:30:16 | When the QR was made |
| GPS position | 34.04120, 71.46300 | Where the QR was made (only when GPS is on) |
| GPS accuracy | ±8 m | Weak fixes are refused |
| Fake-GPS flag | No | Catches mock-location apps |
| One-time code | a8f3c2… | Stops one QR being used twice |
| Signature | 88 characters | Proves the QR is genuine and unedited |

**How authentication works offline**

1. At first setup, the operator app creates a private key and a public key (Ed25519). The private key never leaves the phone.
2. The operator shows a one-time registration QR with their ID, name, plate and public key. The engineer scans it and approves the operator, and the engineer app saves the public key. The engineer app then shows a site QR; the operator scans it so their app knows the site area and the engineer's key.
3. For each trip, the operator app signs the QR with its private key. The engineer app checks the signature against the saved public key.
4. The operator app is locked with a PIN or fingerprint, so only that operator can generate QR codes.

**The ****checks when a QR is scanned (1–5 always; 6–7 only when GPS is set to Enforce)**

1. Signature is valid: the QR is genuine and nothing was changed.
2. Operator is registered and active on this site.
3. QR was generated less than 5 minutes ago: an old screenshot fails.
4. One-time code has not been seen before: one QR cannot create two tickets.
5. Generated time is not more than 2 minutes ahead of the scan time: catches a wrong phone clock.
6. Operator's GPS in the QR is real (not faked) and inside the site area.
7. Engineer's GPS is real, inside the site area and within 100 m of the operator's GPS.

If any check fails, the engineer app shows a red message with the reason, saves no ticket, and logs the failed attempt. The engineer phone's scan time is the official exit time.

## GPS same-site check

The GPS same-site check is built in but dormant: by default the apps read no GPS and no ticket is refused over location. An admin can switch it on later in Admin → GPS same-site check. Phone GPS reads satellites directly, so it needs no internet or SIM when it is on.

| Mode | What the apps do |
| --- | --- |
| Off (default) | No GPS is read; only checks 1–5 run; nobody waits for a fix |
| Record only | Both positions and the distance are saved with each ticket, but nothing is refused over GPS |
| Enforce | Checks 6 and 7 apply; a ticket is refused when the phones are not at the site |

The steps and rules below apply in Record only and Enforce.

**How it works**

1. **Site setup, once:** the engineer stands at the site exit and taps "Use my location". The app saves that point and a radius as the site area.
2. **Operator makes a trip QR:** the operator app reads GPS and puts the position, its accuracy and a fake-GPS flag inside the signed QR. In Enforce, no GPS fix means no QR.
3. **Engineer scans:** the engineer app reads its own GPS at that moment.
4. **Checks 6 and 7** (see the list above) compare the two positions. Both positions and the distance between them are saved with the ticket.

**Rules**

| Rule | Default |
| --- | --- |
| Site area | 150 m around the exit point |
| Most distance between the two phones | 100 m |
| GPS accuracy needed | ±50 m or better |
| Fake GPS (mock location app) | Always rejected |
| Wait for a GPS fix | Up to 60 s, then "Move to open sky" |

With no internet, the first GPS fix after a phone is switched on can take a minute or more, because it cannot download satellite helper data. Later fixes are quick. Location is used only while the app is open, never in the background.

On the operator's phone, GPS shows only one sign: a green **In site** or a red **Off site**. No map, distance or accuracy figures are shown there.

## Dormant features (Site Engineer app)

Four more features are built into the engineer app and switched **Off** in Admin → Feature lab. None of them change the operator app, and none need internet.

### Offline KPK map

- **What it does:** shows the site exit, the site area circle and, when GPS is on, where each QR was made and scanned.
- **Map data:** OpenStreetMap for Khyber Pakhtunkhwa, built once on a PC from the Geofabrik Pakistan extract, clipped to the KPK boundary and saved as one vector MBTiles file.
- **Getting it onto the phone:** Admin → Feature lab → Map → Load map pack, from a file copied by USB or downloaded once on Wi-Fi. After that it works offline.
- **Shown with:** the credit "© OpenStreetMap contributors", as the ODbL licence requires.

### Load and cost

- **Load source, best first:** a sensor reading (see Sensors), then a weighbridge or telemetry file, then an estimate.
- **Estimate:** load (m³) = dumper capacity × fill level; weight (t) = load × material density. The engineer taps a fill picture at the scan: empty, half, three-quarters or full.
- **Defaults to set per site:** capacity per plate (for example 10 m³), density per material (for example 1.6 t/m³ for loose soil), currency PKR.
- **Cost:** rate per trip, per tonne or per m³, chosen in Admin.
- **Analysis:** tonnes and cost per dumper per day, trips per hour, time between exits (cycle time) and month-to-date totals.
- **Camera-based load detection** from a photo of the dumper bed is a research item, not part of version 1.

### Falsehood analysis

Plain rules flag records that look wrong; each flag says why, and the engineer decides. Nothing is blocked automatically.

| Flag | Default rule |
| --- | --- |
| Cycle too short | Same dumper exits twice within 20 minutes |
| Load mismatch | Marked full but the sensor reads under 50% of capacity, or weight above capacity |
| Many rejections | 3 or more rejected scans for one operator in a day |
| Clock games | Repeated "phone clock wrong" rejections |
| Off-site QR | QR made outside the site area (GPS on) or a fake-GPS flag |
| Sensor silent | Sensor expected but no reading, or a sudden zero |
| Odd hours | Trip outside the site's working hours |

Each operator gets a daily risk score from 0 to 100, the weighted sum of their flags, with the reasons listed under it.

### Sensors (ESP32 or telemetry)

- **ESP32 on the dumper:** an ESP32 board with a load cell (HX711 amplifier) or an ultrasonic bed-level sensor sends load in kg, fill %, battery and a time stamp over Bluetooth LE. Each reading is signed with a key set when the device is paired, so a fake device can't send numbers.
- **When it is read:** the engineer's phone reads it at the exit scan, when the dumper is a few metres away. The operator app never uses Bluetooth.
- **Telemetry instead:** a CSV or JSON file from a weighbridge or fleet tracker, imported in Admin and matched to tickets by plate and time (±10 minutes).
- **Bluetooth library:** flutter_blue_plus 2.x needs a paid licence for for-profit use, which matters once a company joins. Use flutter_blue_ultra, an open-source continuation of the 1.x API, or flutter_blue_plus 1.x (BSD-3), and check the licence file before release.

## Permissions and pop-ups

Every permission is asked only when its feature is first used: first an in-app pop-up explains why in one line with a picture, then Android's own dialog appears. If someone refuses twice, a card offers "Open settings".

| Permission | App | Asked when | Pop-up line |
| --- | --- | --- | --- |
| Camera | Both | First QR or receipt scan | "The camera scans QR codes. No photos are saved." |
| Location (precise, only while open) | Engineer; operator only if GPS is on | GPS switched to Record only or Enforce | "Location checks that you are at the site. It stays on this phone." |
| Nearby devices (Bluetooth scan and connect) | Engineer only | Sensors switched on | "Bluetooth reads the load sensor on the dumper." |
| Notifications | Engineer only | Backup reminder turned on | "A reminder to save the daily backup." |

No storage permission is needed: PDFs are saved to Downloads through Android's media store, and backups are picked with the system file picker. Bluetooth scanning is declared with the neverForLocation flag, because the app never works out location from Bluetooth.

## Ticket data

Every ticket stores eight fields; the three GPS rows are filled only when GPS is set to Record only or Enforce.

| Field | Comes from | Example |
| --- | --- | --- |
| Date | Engineer phone, at scan | 02-12-2026 |
| Ticket No. | Engineer app, automatic | STE-07 |
| Operator name | QR | Gul Khan |
| Operator ID | QR | OP-014 |
| Dumper plate | QR | LES-4521 |
| Generated time | QR | 12:30:16 |
| Operator GPS | QR | 34.04120, 71.46300 |
| Scan (exit) time | Engineer phone, at scan | 12:31:02 |
| Engineer GPS | Engineer phone, at scan | 34.04131, 71.46288 |
| Distance between phones | Engineer app | 16 m |
| Status | Engineer app | Valid |

Ticket numbers are made only by the engineer app, so they never clash. The format is STE plus a counter: STE-01, STE-02 and so on, restarting each day. The date on the ticket keeps every ticket unique.

## Offline storage and records

Every ticket is saved in a database on the phone and never deleted automatically, so month-end and year-end reports can be made at any time.

- **Storage:** an on-device database (SQLite), not the app cache. Android can clear the cache without warning; the database stays until the app is uninstalled.
- **Daily view:** the home screen shows today's tickets and trip count. A date picker opens any earlier day.
- **History:** all past days stay on the phone for monthly and yearly reports.
- **Size:** a ticket with both GPS positions is still under 1 KB. Even 200 trips a day comes to under 75 MB a year.
- **Operator side:** the operator app saves each QR it generated. After scanning the receipt QR (see Ticket flow), it also saves the ticket number and scan time.

**Risk:** if a phone is lost, broken or the app is removed, its records are gone. The engineer app should export a backup file each day that can be copied off the phone and restored on a new one.

## PDF reports

Both apps make PDFs offline, whenever needed, from the records stored on the phone. The engineer's reports cover every dumper; the operator's cover only their own trips.

| Report | What it shows |
| --- | --- |
| Daily | Every ticket that day in time order (with GPS distance when GPS is on), total trips, trips per dumper |
| Monthly | Trips per day, trips per dumper, month total, full ticket list at the end |
| Yearly | Trips per month, trips per dumper, year total |

Every PDF has a header with the site name, report period, who made it and when, plus page numbers. Files save to the phone's Downloads folder and can be shared by WhatsApp or email when there is signal. The page layouts are drawn on the [screens canvas](https://claude.ai/artifact/PRidoXAvpAXRpt3shnFfow).

## Data tables

Each app keeps its records in one SQLite database on the phone. Private signing keys are kept apart, in the phone's secure key storage, and never go into a backup file.

| Table | App | Holds |
| --- | --- | --- |
| site | Engineer | Site code (STE), site name, exit point GPS, radius, today's ticket counter |
| operators | Engineer | Operator ID, name, plate, public key, active or inactive, date registered |
| tickets | Engineer | Ticket no., date, operator ID, plate, QR time, scan time, both GPS positions, distance, one-time code (unique, so it cannot repeat) |
| failed_scans | Engineer | Time, failed check, operator ID and plate when readable |
| my_profile | Operator | Own ID, name, plate, public key, PIN hash, the site and engineer key from the site QR |
| my_trips | Operator | Each QR made: time, GPS, one-time code; ticket no. and exit time once the receipt is scanned |
| settings | Both | Theme, language, last backup time |
| loads | Engineer | Ticket no., source (sensor, file, estimate), fill level, m³, tonnes, cost (dormant) |
| sensor_devices | Engineer | ESP32 name, plate, pairing key, last reading, battery (dormant) |
| telemetry_rows | Engineer | Imported file name, plate, time, weight, matched ticket (dormant) |
| flags | Engineer | Flag type, ticket or operator, reason, score, reviewed by engineer (dormant) |
| feature_switches | Engineer | GPS mode, map, load and cost, analysis, sensors: all Off by default |

## QR formats

The apps use four kinds of QR. Each is a short JSON text with a version and a type, signed with Ed25519.

> **As built:** the exact byte format, field order and the protocol fixes (site code in the trip QR, trip code in the receipt, raw QR and hash chain stored with each ticket) are in [04_qr_protocol.md](04_qr_protocol.md). Where this section differs, that file wins.

| QR | Shown by | Scanned by | Holds | Signed by |
| --- | --- | --- | --- | --- |
| Registration | Operator app, once | Engineer | Operator ID, name, plate, public key | Operator |
| Site | Engineer app, once per operator | Operator | Site code and name, exit point, radius, engineer public key | Engineer |
| Trip | Operator app, each trip | Engineer | Operator ID, plate, time, one-time code; GPS, accuracy and fake-GPS flag when GPS is on | Operator |
| Receipt | Engineer app, after each ticket | Operator | Ticket no., plate, exit time; engineer GPS and distance when GPS is on | Engineer |

A trip QR looks like this (signature shortened):

```json
{"v":1,"t":"trip","op":"OP-014","pl":"LES-4521","ts":"2026-12-02T12:30:16+05:00","lat":34.04120,"lng":71.46300,"acc":8,"mock":false,"n":"a8f3c2d91b","sig":"…"}
```

The signature covers every field except sig. Times carry the +05:00 Pakistan offset so both phones read them the same way. Each QR stays under about 300 characters, small enough for cheap phone cameras to read quickly.

## Edge cases

Each case below has a fixed rule, so neither app has to guess.

| Case | What happens |
| --- | --- |
| More than 99 trips in a day | Numbers carry on: STE-100, STE-101 and so on |
| QR made before midnight, scanned after | The ticket takes the scan date |
| Operator's phone clock is fast | Check 5 rejects the QR, with "Check this phone's time" |
| Operator's phone clock is slow | Check 3 rejects the QR as too old, with the same message |
| Engineer's phone clock goes backwards | The app warns if the time is earlier than the last saved ticket, and compares it with the time in the GPS fix where the phone reports it |
| No GPS fix | Only in Enforce: the operator app cannot make a QR and shows "Move to open sky"; engineer app waits up to 60 s before scanning |
| Fake-GPS app turned on | Only in Enforce: the operator app refuses to make a QR, and check 6 or 7 rejects any that gets through |
| Same QR scanned twice | Check 4 rejects the second scan |
| Receipt not scanned | The engineer's ticket still counts; the operator's trip shows "No receipt" |
| Operator's phone lost or app reinstalled | Engineer sets the operator inactive; the new phone registers with a new key |
| Engineer's phone lost | Restore the latest backup on a new phone, then each operator scans the new site QR (the old key is gone) |

## Build setup

One Flutter project builds both apps as two flavours, each with its own name and icon, sharing the QR, signing, GPS and database code. Android comes first, targeting Android 16 (API level 36), which Google Play has required for new apps since 31 August 2026.

| Need | Package | Offline note |
| --- | --- | --- |
| Scan QR codes | mobile_scanner | Keep the default bundled ML Kit, which ships inside the app (about 3–10 MB larger) |
| Draw QR codes | qr_flutter | Drawn on the phone |
| GPS and fake-GPS flag | geolocator | Each position carries isMocked for mock-location apps |
| Sign and verify | cryptography + cryptography_flutter | Ed25519 |
| Database | drift (SQLite) | sqflite also works |
| Private key | flutter_secure_storage | Kept out of the database and backups |
| Fingerprint and PIN | local_auth | PIN as the fallback |
| Make PDFs | pdf + printing | Bundle fonts in the app; the PdfGoogleFonts helper downloads them, so skip it |
| Save and share | path_provider, share_plus | Sharing waits for signal |
| Languages | flutter_localizations, intl | Translation files ship inside the app |

Check each package's latest version on pub.dev when the project is set up. Your PC needs Flutter and Android Studio, plus one Android phone with a camera for testing.

## Language

Both apps launch in English and Urdu, with Pashto added next; the language is picked at first setup and can be changed later.

- All words live in translation files, so adding Pashto needs no code change.
- Urdu and Pashto read right to left, so screens mirror; QR codes, ticket numbers and plates stay left to right.
- PDFs are made offline, so an Urdu font (for example Noto Nastaliq Urdu) is bundled in the app.

## Test plan

Every case below should pass with both phones in airplane mode, followed by a one-week trial at one site.

- [x] Normal trip: ticket saved, receipt scanned, both apps show the same STE number
- [x] QR older than 5 minutes is rejected
- [x] Same QR scanned twice: the second scan is rejected
- [x] Operator's clock 10 minutes fast, then 10 minutes slow
- [x] QR from an inactive operator, and from an unregistered phone
- [x] Fake-GPS app turned on, on each phone in turn
- [x] Operator 300 m from the exit: rejected by the distance check
- [x] Engineer outside the site area: scanning blocked
- [x] Phone switched off and on with no signal: first GPS fix still arrives
- [x] 120 trips in one day: STE-100 onwards and the PDF totals are right
- [x] QR made at 23:58 and scanned at 00:01
- [x] Backup, wipe the phone, restore on another phone
- [x] Daily, monthly and yearly PDFs match the tickets
- [x] All 4 themes readable in direct sun; 360 px phone and tablet layouts
- [x] GPS set to Off: no GPS prompt anywhere, tickets still saved
- [x] Admin switches GPS to Record only, then Enforce: the PIN is asked and the change is logged

**Site trial:** one week with 2–3 dumpers, keeping paper tickets alongside, then compare the counts.

## Launch checklist

The trial can run on APK files copied straight to the phones; the Play Store is only needed for a wider release.

- [ ] Google Play developer account (one-time $25 fee)
- [ ] On a personal account made after 13 November 2023: a closed test with at least 12 testers opted in for 14 days in a row before production; site operators and engineers can be the testers
- [x] Both apps target Android 16 (API level 36)
- [x] Privacy policy page: camera and location used only while the app is open, and all data stays on the phone
- [x] Play Console data safety form: no data collected or shared off the phone
- [x] App names, icons and store screenshots for both apps, taken from the screens canvas

## Privacy policy and licences

The privacy policy is written as a web page, and both apps link to it from Settings: [Dumper Ticket privacy policy](https://claude.ai/artifact/WJ5UwkYmLmv4Y5UXKB2nFd). It needs sharing as a public link before the Play listing can use it.

What it promises, and what the build must keep true:

- No server, account, ads or analytics, and all records stay on the phones
- Camera only reads QR codes; no photos or video are saved
- Location only when the GPS check is on, and only while the app is open
- Bluetooth only in the engineer app, only for load sensors
- Release builds have no internet permission, so ML Kit's diagnostics can't leave the phone
- Beta study data is used only with written consent
- Summaries in English, Urdu and Pashto; contact yameenimaad@gmail.com

| Where in the apps | Screen |
| --- | --- |
| Engineer: Settings, Help and privacy, Privacy and licences | Privacy policy summary, linking to Licences |
| Operator: Settings, Privacy | Four large lines and a Licences link |

The Licences screen lists every package and its licence. Build it from Flutter's licence registry so new packages show up automatically. Add three entries the registry misses: the Inter and Noto fonts (SIL Open Font License) and the map credit "© OpenStreetMap contributors" (ODbL), which also shows on the map itself.

## Store readiness

Everything Google Play asks for is written down in the [Dumper Ticket — Play Store kit](https://claude.ai/artifact/PMoTHAFJRQbSbsozYfSvur). The graphics are in Dumper_Ticket_store_graphics.zip.

| Item | Site Engineer app | Operator app |
| --- | --- | --- |
| Store name | Dumper Ticket: Site Engineer | Dumper Ticket: Operator |
| Package ID (permanent) | io.github.yameenimaad.dumperticket.engineer | io.github.yameenimaad.dumperticket.operator |
| Data safety | No data collected or shared | Same |
| Permissions | Camera, location, nearby devices, notifications | Camera, location |
| Rating and audience | Everyone, "Shares location" note; adults only | Same |
| Graphics | Icon, feature graphic, 6 screenshots | Icon, feature graphic, 4 screenshots |

Two things decide whether the listing is honest. First, the release builds must have no internet permission, or the data safety form has to declare ML Kit's diagnostics. Second, the listing describes only features that are switched on, so the map, load and cost, record checks and sensors stay out of it for now.

A personal Play account needs a closed test with 12 or more testers for 14 days in a row before production. The beta participants can be those testers.

## Beta, research and company pilot

The beta is also a research study, so it can lead to a paper and, if it goes well, a company pilot. The full plan, paper draft, consent form, data plan and pilot terms are in [Dumper Ticket — research and beta pack](https://claude.ai/artifact/Fzz7x32mSQ5pxGBJbWWS9G).

- **Beta:** 4 weeks at 1 or 2 sites near Peshawar, after ethics approval. It runs alongside the site's current record, so nobody's pay depends on the app.
- **Measures:** exit exchange time, refusals by reason, scripted attacks (target 0 accepted), daily count against the reference, and usability (SUS) for operators and engineers.
- **Paper:** a conference paper on the protocol and early results, then a journal paper on the full beta. ITcon and ISARC suit the topic.
- **Company pilot:** starts only if the beta meets its targets and an MoU is agreed. It would cover 3 to 5 sites for 3 months, turning modules on one at a time.

## Decisions to confirm

These points are proposals in this spec and need a yes or a change before building starts.

- [x] **Receipt QR:** keep the 2-second receipt step? Without it, operator PDFs show only generated times, not ticket numbers or exit times.
- [x] **QR validity:** is 5 minutes from generation to scan right for this site?
- [x] **Ticket number format:** STE-01, STE-02 and so on, restarting each day.
- [x] **Backup:** where should the daily backup file go: USB, another phone, or Google Drive when there is signal?
- [x] **Platform:** Android first, built in Flutter so iOS can follow later?
- [x] **Engineer phone change:** if the engineer or phone changes mid-project, should the operator list and records move by backup file?
- [ ] **Multi-site admin:** leave a view across all sites out of this version?
- [ ] **GPS limits****, for when GPS is turned on****:** site area 150 m, phones within 100 m of each other, accuracy ±50 m or better?
- [ ] **No GPS fix****, in Enforce mode****:** block the QR and the scan until GPS works, with no manual override?
- [ ] **Site QR:** operators scan the engineer's site QR once, right after registering?
- [ ] **Language:** English and Urdu at launch, Pashto next? For the Operator app, Pashto at launch is proposed, since most operators in Khyber Pakhtunkhwa speak it.
- [ ] **One project:** one Flutter project that builds both apps?
- [x] **GPS:** built in but Off for now; an admin can switch it to Record only or Enforce later
- [x] **Tabs:** Settings in both apps, Admin in the engineer app
- [ ] Operator app: one fixed high-contrast look (Night blue) with no theme picker, as in Feature split by app?
- [ ] Dormant features: map, load and cost, record checks and sensors all ship Off, and are turned on per site in Feature lab?
- [ ] No internet permission in release builds, which keeps the data safety answer at "No data collected"?
- [ ] Bluetooth library: flutter_blue_plus 1.x (BSD-3) or another free option, because 2.x needs a paid licence for company use?
- [ ] App licence: proprietary (all rights reserved) for now, with open core as a later option?
- [ ] Store names and package IDs as in Store readiness? The package IDs can't change after the first upload.

## Sources

- [App testing requirements for new personal developer accounts](https://support.google.com/googleplay/android-developer/answer/14151465) (Play Console Help)
- [Target API level requirements for Google Play apps](https://support.google.com/googleplay/android-developer/answer/11926878?hl=en) (Play Console Help)
- [geolocator changelog](https://pub.dev/packages/geolocator/changelog) and [isMocked example](https://kiwix.lema.org/stackoverflow.com_en_all_2023-11/questions/71478581/detect-mock-location-in-flutter)
- [mobile_scanner documentation](https://pub.dev/documentation/mobile_scanner/7.3.0/) (bundled ML Kit size)
- [cryptography package](https://pub.dev/packages/cryptography)
- [pdf package](https://pub.dev/packages/pdf) and [printing package](https://pub.dev/documentation/printing/latest/)
- [Google Play $25 registration fee](https://dev.to/tizoc_araujo_3cd9fb67191f/google-play-personal-account-vs-organization-account-does-the-12-tester-rule-apply-to-you-242n) (DEV Community)
