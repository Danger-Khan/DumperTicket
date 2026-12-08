<!-- Author::ImaadUllahKhanYameen -->
# Dumper Site Engineer: Play listing

| Field | Value |
| --- | --- |
| App name | Dumper Site Engineer |
| Package name | `com.yameen.dumper.engineer` |
| Type / price | App / Free |
| Category | Business |
| Email | yameenimaad@gmail.com |
| Website | https://danger-khan.github.io/ |
| Privacy policy | https://danger-khan.github.io/dumper-ticket/site-privacy.html |
| Upload file | `DumperTicket/apk/Dumper-Site-Engineer-0.2.0.aab` |
| Release name | 0.2.0 (2) - Test |

## Short description

```
Scan signed dumper trip QRs at the site exit. Tickets and PDF reports, offline.
```

## Full description

```
Dumper Site Engineer records every dumper trip as it leaves your site, with no internet and no paper slips.

Each operator shows a trip QR made by the Dumper Operator app. You scan it at the exit, and the app saves a numbered ticket: STE-01, STE-02 and so on, fresh every day.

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
• Backup and restore, with an evening reminder to save a backup
• Optional load and cost, record checks and weighbridge file import
• An Admin tab for site rules, protected by your PIN and logged
• An optional GPS same-site check, off unless your site turns it on
• Four colour themes, including one for bright sun

Private by design: the app has no account, no ads and no server. Your records stay on your phone until you share a PDF or backup yourself.

The app is in beta. Send questions and ideas to yameenimaad@gmail.com.
```

## Release notes

```
<en-US>
First test release of Dumper Site Engineer.
• Scan trip QRs and save numbered tickets
• Register operators and show receipt QRs
• Daily, monthly and yearly PDF reports
• Backup and restore
• Optional GPS check, load and cost, record checks, weighbridge import
• Works without internet
Drivers use Dumper Operator.
</en-US>
```

## Graphics (folder `DumperTicket/store/graphics`)

| Play field | File |
| --- | --- |
| App icon | `icons/engineer_icon_512.png` |
| Feature graphic | `feature/engineer_feature_1024x500.png` |
| Phone screenshots | all files in `screens/engineer_phone/` |
| 7-inch tablet screenshots | `screens/engineer_tablet7/` |
| 10-inch tablet screenshots | `screens/engineer_tablet10/` |
| Chromebook screenshots | `screens/engineer_chromebook/` |
| Foldable screenshots (if the slot is shown) | `screens/engineer_foldable/` |

These are the real app screens, rendered on the computer with made-up sample data
(`test_media/store_shots_test.dart`). `screens/engineer/` holds the older design drawings; do not upload those.

## App content

| Section | Answer |
| --- | --- |
| Data safety | No data collected, no data shared |
| Ads | No |
| Advertising ID | Not used |
| Target audience | 18 and over |
| Content rating | Utility/productivity; no violence, gambling or user chat; a trip QR can carry location when GPS is on |
| News, health, financial, government | No |

## App access (note for Google's reviewers)

Choose "All or some functionality is restricted" and paste:

> The app works fully offline with no login. Open it, then set it up with any name and PIN 1234
> (Operator: plate LES-4521). The full trip flow needs both Dumper Operator and Dumper Site
> Engineer on two phones: the operator shows a registration QR, the engineer scans it
> (Operators, Register operator) and shows the site QR, which the operator scans. Then Trip QR
> on one phone and Scan exit QR on the other records a ticket. GPS, load and cost, record checks
> and file import are off by default.
