<!-- Author::ImaadUllahKhanYameen -->
# Dumper Operator: Play listing

| Field | Value |
| --- | --- |
| App name | Dumper Operator |
| Package name | `com.yameen.dumper.operator` |
| Type / price | App / Free |
| Category | Business |
| Email | yameenimaad@gmail.com |
| Website | https://danger-khan.github.io/ |
| Privacy policy | https://danger-khan.github.io/dumper-ticket/operator-privacy.html |
| Upload file | `DumperTicket/apk/Dumper-Operator-0.2.0.aab` |
| Release name | 0.2.0 (2) - Test |

## Short description

```
Show one QR at the site exit. Every dumper trip is saved on your phone.
```

## Full description

```
Dumper Operator is the driver's side of Dumper Ticket. It is built to be simple: big buttons and few words.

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

You need a site engineer using Dumper Site Engineer.

The app is in beta. Send questions to yameenimaad@gmail.com.
```

## Release notes

```
<en-US>
First test release of Dumper Operator.
• Show a signed trip QR at the site exit
• Scan the receipt to save your ticket number
• Today's trips and a PDF of all your trips
• Open with PIN or fingerprint
• "In site / Off site" sign when your site uses GPS
• Pashto, Urdu and English (translations still being checked)
• Works without internet
You need a site engineer using Dumper Site Engineer.
</en-US>
```

## Graphics (folder `DumperTicket/store/graphics`)

| Play field | File |
| --- | --- |
| App icon | `icons/operator_icon_512.png` |
| Feature graphic | `feature/operator_feature_1024x500.png` |
| Phone screenshots | all files in `screens/operator/` |

The screenshots were drawn from the design, not taken from the built app. Replace them
with real ones before production.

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
