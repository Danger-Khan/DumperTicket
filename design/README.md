# Screens

Every screen of both apps, designed at 390 × 844 (a common Android phone) and laid out to stretch to any width up to 560 px of content, with tablets centring it.

| Folder | What it holds |
| --- | --- |
| `png/` | A picture of each screen in the Night blue theme. Look at these first. |
| `preview/` | Each screen as plain HTML. Open one in a browser, or with VS Code's Live Preview. |
| `screens/` | The design-canvas source files (`.dc.html`). Colours are tokens such as `{{c.primary}}`, filled from the theme table below. `canvas.json` is the board layout. |

## Colour themes

The Site Engineer app offers all four. The Operator app uses Night blue only (pending decision).

| Token | Night blue | Daylight | Midnight purple | Safety orange |
| --- | --- | --- | --- | --- |
| bg | #0B1220 | #F3F5F9 | #0E0B1A | #121416 |
| surface | #131C2E | #FFFFFF | #17132A | #1B1E22 |
| surface2 | #1B2740 | #E6EBF3 | #221C3B | #262A30 |
| border | #26344F | #CBD4E1 | #332A55 | #343A42 |
| nav | #0F1828 | #FFFFFF | #120E22 | #16191C |
| text | #E8EEF8 | #0B1220 | #EEEAF8 | #F1F3F5 |
| muted | #9AA8BF | #46546B | #A69CC4 | #A8B0BA |
| accentText | #60A5FA | #1D4ED8 | #A78BFA | #FB923C |
| primary | #2563EB | #1D4ED8 | #6D28D9 | #C2410C |
| accent | #3B82F6 | #2563EB | #8B5CF6 | #F97316 |
| success | #4ADE80 | #15803D | #4ADE80 | #4ADE80 |
| danger | #F87171 | #B91C1C | #F87171 | #FB7185 |
| dangerBg | #2A1418 | #FEF2F2 | #2A1420 | #2B1519 |
| dangerText | #F3D3D3 | #7F1D1D | #F3D3DD | #F6D2D6 |
| avatar | #1E3A6E | #DBE6FB | #3B2A6E | #4A2A12 |
| disabled | #5B6A84 | #A3AEC0 | #5E5680 | #5D646E |

Font: Inter (bundle it in the app). QR codes are always dark modules on white, whatever the theme.

## Screen index


### Dumper Operator app

| Screen | What it shows | Files |
| --- | --- | --- |
| OpRegister | Operator · Register | [png](png/OpRegister.png) · [html](preview/OpRegister.html) |
| Main | Operator · Home (simple: big Trip QR, today's trips) | [png](png/Main.png) · [html](preview/Main.html) |
| OpTripQR | Operator · Trip QR | [png](png/OpTripQR.png) · [html](preview/OpTripQR.html) |
| OpConfirmed | Operator · Trip recorded | [png](png/OpConfirmed.png) · [html](preview/OpConfirmed.html) |
| OpRecords | Operator · My trips + PDF of all trips | [png](png/OpRecords.png) · [html](preview/OpRecords.html) |
| OpSetup | Operator · First setup | [png](png/OpSetup.png) · [html](preview/OpSetup.html) |
| OpUnlock | Operator · PIN unlock | [png](png/OpUnlock.png) · [html](preview/OpUnlock.html) |
| OpNoGps | Operator · Finding location (Enforce mode only) | [png](png/OpNoGps.png) · [html](preview/OpNoGps.html) |
| OpSettings | Operator · Settings (language, PIN, help, privacy) | [png](png/OpSettings.png) · [html](preview/OpSettings.html) |
| OpHomeInSite | Operator · Home, GPS on: In site | [png](png/OpHomeInSite.png) · [html](preview/OpHomeInSite.html) |
| OpHomeOffSite | Operator · Home, GPS on: Off site | [png](png/OpHomeOffSite.png) · [html](preview/OpHomeOffSite.html) |
| OpPermCamera | Operator · Camera pop-up | [png](png/OpPermCamera.png) · [html](preview/OpPermCamera.html) |
| OpPrivacy | Operator · Privacy (short) | [png](png/OpPrivacy.png) · [html](preview/OpPrivacy.html) |

### Site Engineer app

| Screen | What it shows | Files |
| --- | --- | --- |
| EngHome | Engineer · Home | [png](png/EngHome.png) · [html](preview/EngHome.html) |
| EngScan | Engineer · Scan exit QR | [png](png/EngScan.png) · [html](preview/EngScan.html) |
| EngSaved | Engineer · Ticket saved | [png](png/EngSaved.png) · [html](preview/EngSaved.html) |
| EngRejected | Engineer · Rejected | [png](png/EngRejected.png) · [html](preview/EngRejected.html) |
| EngOperators | Engineer · Operators | [png](png/EngOperators.png) · [html](preview/EngOperators.html) |
| EngReports | Engineer · Reports | [png](png/EngReports.png) · [html](preview/EngReports.html) |
| EngSiteSetup | Engineer · Site area (when GPS is on) | [png](png/EngSiteSetup.png) · [html](preview/EngSiteSetup.html) |
| EngOperatorAdded | Engineer · Operator added + site QR | [png](png/EngOperatorAdded.png) · [html](preview/EngOperatorAdded.html) |
| EngOperatorDetail | Engineer · Operator details | [png](png/EngOperatorDetail.png) · [html](preview/EngOperatorDetail.html) |
| EngTickets | Engineer · Today's tickets | [png](png/EngTickets.png) · [html](preview/EngTickets.html) |
| EngRestore | Engineer · Restore backup | [png](png/EngRestore.png) · [html](preview/EngRestore.html) |
| EngRejectedGps | Engineer · Rejected: not at the site (Enforce mode only) | [png](png/EngRejectedGps.png) · [html](preview/EngRejectedGps.html) |
| EngAdmin | Engineer · Admin tab | [png](png/EngAdmin.png) · [html](preview/EngAdmin.html) |
| EngSettings | Engineer · Settings tab | [png](png/EngSettings.png) · [html](preview/EngSettings.html) |

### Site Engineer app: features off for now, permissions, privacy

| Screen | What it shows | Files |
| --- | --- | --- |
| EngFeatures | Engineer · Feature lab (all off) | [png](png/EngFeatures.png) · [html](preview/EngFeatures.html) |
| EngMap | Engineer · Offline KPK site map (off) | [png](png/EngMap.png) · [html](preview/EngMap.html) |
| EngLoadCost | Engineer · Load and cost (off) | [png](png/EngLoadCost.png) · [html](preview/EngLoadCost.html) |
| EngInsights | Engineer · Record checks / falsehood analysis (off) | [png](png/EngInsights.png) · [html](preview/EngInsights.html) |
| EngSensors | Engineer · Sensors: ESP32 BLE or telemetry file (off) | [png](png/EngSensors.png) · [html](preview/EngSensors.html) |
| EngPermissions | Engineer · Permissions | [png](png/EngPermissions.png) · [html](preview/EngPermissions.html) |
| EngPermCamera | Engineer · Camera pop-up (app's own) | [png](png/EngPermCamera.png) · [html](preview/EngPermCamera.html) |
| EngPermBluetooth | Engineer · Nearby devices (Android dialog) | [png](png/EngPermBluetooth.png) · [html](preview/EngPermBluetooth.html) |
| LegalPrivacy | Engineer · Privacy policy | [png](png/LegalPrivacy.png) · [html](preview/LegalPrivacy.html) |
| LegalLicenses | Both apps · Licences | [png](png/LegalLicenses.png) · [html](preview/LegalLicenses.html) |

### Other boards

| Screen | What it shows | Files |
| --- | --- | --- |
| ThemePicker | Both apps · Theme picker | [png](png/ThemePicker.png) · [html](preview/ThemePicker.html) |
| PdfDaily | PDF · Daily report (A4) | [png](png/PdfDaily.png) · [html](preview/PdfDaily.html) |
| PdfMonthly | PDF · Monthly report (A4) | [png](png/PdfMonthly.png) · [html](preview/PdfMonthly.html) |
| PdfYearly | PDF · Yearly report (A4) | [png](png/PdfYearly.png) · [html](preview/PdfYearly.html) |
