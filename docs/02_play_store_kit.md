# Dumper Ticket — Play Store kit

2026-12-03 · Danger Khan

## Status

The store material for both apps is ready. What's left is the developer's part: the Play account, signed builds and 12 testers.

| Item | State | Where |
| --- | --- | --- |
| Privacy policy page | Written; becomes usable once it's shared as a public link | `store/privacy-policy/index.html` (online: https://claude.ai/artifact/WJ5UwkYmLmv4Y5UXKB2nFd) |
| Listing text, both apps | Ready to paste | Store listing text, below |
| Icons, feature graphics, 10 screenshots | Ready to upload | `store/graphics/` |
| Data safety, content rating, app access answers | Ready, provided the no-internet build rule is followed | Sections below |
| Play developer account, upload key, AAB builds | Developer to do | Release checklist, below |
| 12+ testers opted in for 14 days | Developer to do | Closed test plan, below |

Google Play needs the privacy policy at a public web address that isn't a PDF. Share the page publicly from its menu, or copy the same HTML to GitHub Pages at yameenimaad.github.io.

## App identity

These are two separate store listings built from one Flutter project. The package ID is permanent after the first upload, so confirm both before building.

| Field | Site Engineer app | Operator app |
| --- | --- | --- |
| App name (30 characters max) | Dumper Ticket: Site Engineer | Dumper Ticket: Operator |
| Package ID (applicationId) | io.github.yameenimaad.dumperticket.engineer | io.github.yameenimaad.dumperticket.operator |
| Flutter flavour | engineer | operator |
| Category | Business | Business |
| Price | Free | Free |
| Contact email | yameenimaad@gmail.com | yameenimaad@gmail.com |
| Website (optional) | github.com/yameenimaad | github.com/yameenimaad |
| Privacy policy URL | The public link of the privacy page | Same page |
| Default listing language | English (United States) | English (United States) |
| First country | Pakistan | Pakistan |

The package IDs use the developer's GitHub address so no domain has to be bought. If a company later publishes the apps under its own account, it can't move these IDs to new names. It can take over the listings by transferring the apps to its Play account.

## Store listing text

Paste these as written. The full descriptions mention only what works in the first release. Map, load and cost, record checks and sensors stay out until they are switched on.

### Site Engineer app

**Short description (79 of 80 characters)**

```text
Scan signed dumper trip QRs at the site exit. Tickets and PDF reports, offline.
```

**Full description**

```text
Dumper Ticket: Site Engineer records every dumper trip as it leaves your site, with no internet and no paper slips.

Each operator shows a trip QR made by the Dumper Ticket: Operator app. You scan it at the exit, and the app saves a numbered ticket: STE-01, STE-02 and so on, fresh every day.

Every scan runs five checks on the phone:
• The QR is signed by a registered operator's phone
• The operator is active at this site
• The QR is less than 5 minutes old
• The QR has not been used before
• The operator's phone clock is correct

Old, copied, edited or fake QR codes are refused, and every failed try is logged.

What you get:
• Each dumper plate locked to one registered operator
• A receipt QR so the operator's phone saves the ticket number too
• Daily, monthly and yearly PDF reports, made on the phone
• A daily backup file and a reminder to save it
• An Admin tab for site rules, protected by your PIN and logged
• An optional GPS same-site check, off unless your site turns it on
• Four colour themes, including one for bright sun

Private by design: the app has no account, no ads and no server. Your records stay on your phone until you share a PDF or backup yourself.

The app is in beta. Send questions and ideas to yameenimaad@gmail.com.
```

### Operator app

**Short description (71 of 80 characters)**

```text
Show one QR at the site exit. Every dumper trip is saved on your phone.
```

**Full description**

```text
Dumper Ticket: Operator is the driver's side of Dumper Ticket. It is built to be simple: big buttons and few words.

How it works:
1. Register once with the site engineer.
2. At the site exit, tap Trip QR and show the code.
3. Scan the engineer's receipt, and your trip and ticket number are saved.

What you get:
• Today's trips on the home screen
• A PDF of all your trips, for your own record
• PIN or fingerprint lock
• Your dumper plate fixed to your phone, so nobody else can use your trips

Every trip QR is signed by your phone and works for 5 minutes, so it can't be copied or reused.

Private by design: no account, no ads, no internet needed. Your trips stay on your phone.

You need a site engineer using Dumper Ticket: Site Engineer.

The app is in beta. Send questions to yameenimaad@gmail.com.
```

## Graphics

All 14 images in `store/graphics/` meet Google Play's sizes and formats. They were drawn from the screens canvas in the Night blue theme. [Play asset rules](https://support.google.com/googleplay/android-developer/answer/9866151)

| File | Size (px) | Format | Use |
| --- | --- | --- | --- |
| icons/engineer_icon_512.png | 512 × 512 | 32-bit PNG, full square | Site Engineer store icon (Play rounds the corners) |
| icons/operator_icon_512.png | 512 × 512 | 32-bit PNG, full square | Operator store icon |
| icons/*.svg | vector | SVG | Source for the Android adaptive launcher icons |
| feature/engineer_feature_1024x500.png | 1024 × 500 | 24-bit PNG, no alpha | Site Engineer feature graphic |
| feature/operator_feature_1024x500.png | 1024 × 500 | 24-bit PNG, no alpha | Operator feature graphic |
| screens/engineer/01–06 | 1080 × 1920 each | 24-bit PNG | Home, scan, ticket saved, rejected QR, operators, reports |
| screens/operator/01–04 | 1080 × 1920 each | 24-bit PNG | Home, trip QR, trip recorded, PDF of all trips |

Play needs at least 2 phone screenshots per app, and 4 or more at 1080 px qualify an app for more placements. Both apps meet that. Retake the screenshots from the real app before production, because the store must show the app as it really is.

## Data safety form

Both apps can answer **No data collected, no data shared**, but only if their release builds have no internet permission. Google's ML Kit, which reads the QR codes, is designed to send diagnostics to Google. Those include device model, app package and version, a per-install ID, performance numbers and error codes. [ML Kit data disclosure](https://developers.google.com/ml-kit/android-data-disclosure)

**The rule that makes "No data collected" true.** Add these lines to `android/app/src/main/AndroidManifest.xml` and keep debug builds on their own manifest:

```xml
<uses-permission android:name="android.permission.INTERNET" tools:node="remove"/>
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" tools:node="remove"/>
<uses-permission android:name="com.google.android.gms.permission.AD_ID" tools:node="remove"/>
```

Check each release build with `apkanalyzer manifest permissions app-release.apk`; INTERNET must not appear. In the beta, run a network monitor such as PCAPdroid for a day to confirm the apps send nothing.

| Play Console question | Answer, both apps |
| --- | --- |
| Does your app collect or share any of the required user data types? | No |
| Is all of the user data collected by your app encrypted in transit? | Not asked once the answer above is No |
| Do you provide a way for users to request that their data is deleted? | Not asked; uninstalling removes everything |
| Data processed only on the phone (tickets, names, GPS, sensor readings) | Not "collected" under Play's rules, because it never leaves the device |
| PDFs and backups the user sends with Android's share menu | Not "sharing": the user starts each transfer and expects it |
| Trip and receipt QRs read by the other phone | Not collected by the developer; described in the privacy policy |

**If a later version needs the internet** (for example cloud backup), ML Kit's data must be declared. Answer Yes, then list:

| Data type | Collected | Shared | Purpose | Optional |
| --- | --- | --- | --- | --- |
| App info and performance: diagnostics | Yes | No | Analytics | No |
| Device or other IDs | Yes | No | Analytics | No |

That version would also need the privacy page's ML Kit section changed.

## Permissions and declarations

Neither app uses a permission that needs a special Play declaration. There's no background location, storage, SMS, exact alarm or foreground service.

| Permission | Site Engineer | Operator | Asked when | The app's own pop-up says |
| --- | --- | --- | --- | --- |
| CAMERA | Yes | Yes | First scan | The camera scans QR codes at the site exit. No photos are taken or saved. |
| ACCESS_FINE_LOCATION + ACCESS_COARSE_LOCATION | Yes | Yes | Only when GPS is set to Record only or Enforce | Location checks you are at the site. It is used only while the app is open. |
| BLUETOOTH_SCAN (neverForLocation) + BLUETOOTH_CONNECT | Yes | No | Only when Sensors are turned on | Bluetooth connects to the dumper's load sensor. It is not used to find your location. |
| BLUETOOTH + BLUETOOTH_ADMIN (maxSdkVersion 30) | Yes | No | Android 11 and older only | Same as above |
| POST_NOTIFICATIONS | Yes | No | First time the backup reminder is set | A daily reminder at 18:00 to save a backup file. |
| USE_BIOMETRIC | Yes | Yes | Not a pop-up | (none) |
| RECEIVE_BOOT_COMPLETED | Yes | No | Not a pop-up | (none; restarts the reminder after a reboot) |

The app's own pop-up always comes first, with Continue and Not now. Android's dialog appears only after Continue. If someone says no twice, the feature shows a button that opens Android settings.

Schedule the 18:00 reminder as an inexact alarm (WorkManager). An exact alarm would need the SCHEDULE_EXACT_ALARM declaration. If Sensors later read in the background, that needs a connectedDevice foreground service and its own Play declaration.

## Content rating, audience, ads and app access

Both apps are adult work tools with no ads. Expect an Everyone or PEGI 3 rating with a "Shares location" note.

| Play Console section | Answer, both apps |
| --- | --- |
| Content rating category | Utility, productivity, communication or other |
| Violence, sexual content, language, drugs, gambling | No to all |
| Users interact or exchange content online | No (the QR exchange is phone to phone, offline) |
| Shares the user's location with other users | Yes: with the GPS check on, a trip QR carries where it was made |
| Digital purchases | No |
| Target age groups | 18 and over only |
| Contains ads | No |
| Advertising ID | Not used |
| News, health, financial or government app | No |

**App access (for Google's reviewers).** Choose "All or some functionality is restricted" and paste:

> Both apps work fully offline with no login. Setup: open the app, pick English, enter any name (for example Test Operator), any plate (LES-4521) and PIN 1234. The full flow needs both apps on two phones. The Operator app shows a registration QR. Scan it with the Site Engineer app (Operators, Register operator), then scan the site QR it shows. Then Trip QR on the operator phone and Scan exit QR on the engineer phone records a ticket. The GPS check, map, load and cost, record checks and sensors are off by default.

## Closed test plan

A personal Play account made after 13 November 2023 must run a closed test first. Each app needs at least 12 testers who stay opted in for 14 days in a row before Google allows production.

![closed test path · 4 phases, 2 gates](img/closed_test_plan.png)

One tester group can serve both apps, because each tester opts in to each app separately. Recruit 15 or more people so the test still passes if a few drop out.

- **Who:** site engineers and operators at one or two sites, plus colleagues. Each needs an Android phone with a Gmail account.
- **How:** add everyone to one Google Group, set that group as the testers of both closed tracks, and share the opt-in links on WhatsApp.
- **Feedback:** Play's private feedback button, plus a WhatsApp group for photos of problems. Log every fix, because the production form asks what changed.
- **Updates:** a new build during the 14 days is fine. Testers stay opted in and the count doesn't restart.
- **Company route:** if a company later publishes under its own organisation account, this 12-tester rule doesn't apply to that account.

## Release checklist

Tick these off for each app before the first closed-test upload, then again before production.

- [ ] Play Console developer account opened ($25 once) and identity verified
- [ ] Play App Signing on; upload key made and backed up in two offline places
- [ ] targetSdk and compileSdk 36 (Android 16); minSdk 23, as flutter_secure_storage needs
- [ ] One AAB per flavour: `flutter build appbundle --flavor engineer -t lib/main_engineer.dart`, and the same for operator
- [ ] versionCode goes up by 1 with every upload; versionName 0.9.x during beta
- [ ] Release build obfuscated, and the deobfuscation (mapping) file uploaded
- [ ] Merged manifest checked: no INTERNET, AD_ID or storage permission
- [ ] Native libraries support 16 KB memory pages; Play Console flags any that don't
- [ ] Pre-launch report passes on Play's test phones
- [ ] Privacy page shared as a public link; the same link sits in the app under Settings
- [ ] Licences screen lists every package, the Inter font and © OpenStreetMap contributors (ODbL)
- [ ] Bluetooth library chosen with a licence that allows company use: flutter_blue_plus 1.x (BSD-3) or another free option, not flutter_blue_plus 2.x without a paid licence
- [ ] Listing, graphics, data safety, content rating, target audience, ads and app access all show complete
- [ ] Store screenshots retaken from the real app
