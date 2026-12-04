# Copilot instructions: Dumper Ticket

Full project context is in `CLAUDE.md` at the repo root; read it before suggesting code. The short version:

- Two offline Flutter Android apps (flavours `engineer` and `operator`) that record dumper trips with Ed25519-signed QR codes. No internet permission in release builds.
- The Site Engineer app has every feature. The Operator app stays minimal: Trip QR, today's trips, PDF of all trips, Settings, and an In site / Off site sign when GPS is on. It uses big buttons and text 18 px or larger.
- GPS, map, load and cost, record checks and sensors are dormant modules behind `feature_switches`, all Off by default.
- The spec is `docs/01_spec.md`; the screens are `design/png/`.
- Never add analytics, ads or network SDKs.
