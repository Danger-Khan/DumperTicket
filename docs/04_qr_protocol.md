# Dumper Ticket — QR protocol v1 (as built)

2026-12-04 · This file is the exact rule the code follows (`lib/core/qr/`, `lib/core/checks/`). It refines "QR code and authentication" and "QR formats" in `01_spec.md`. Where the two differ, this file wins, and the spec points here.

## Changes from the spec, and why

| Change | Why |
| --- | --- |
| Signed bytes = the exact JSON text before `"sig"` (see below) | Re-encoding JSON on the other phone changes numbers (`34.04120` → `34.0412`) and breaks valid signatures |
| Trip QR carries the site code `sc` | A QR made for one site can't be used at another |
| Receipt carries `sc`, `op` and the trip's one-time code `n` | The operator app can prove a receipt belongs to *this* trip, not another trip or a shared screenshot |
| One-time code is 16 hex characters (64 bits), unique per operator | 10 characters was short; uniqueness is checked on the pair (operator, code) |
| Check 2 also compares the plate with the registered plate | The plate is fixed to the operator |
| Operator name is not in the trip QR | The engineer app takes it from its `operators` table; smaller QR |
| Every ticket stores the raw signed trip QR and a hash chain | Tickets can be re-verified later and an edited or deleted ticket is detectable |
| Operator app learns its clock error from each receipt (`ex`) | Offline phones drift; this stops false "phone time" rejections |

## Text format and signing

- A QR text is one JSON object, UTF-8, no spaces. Fields appear in the order below. **`sig` is always the last field.**
- `sig` = base64 (with padding, 88 characters) of the 64-byte **Ed25519** signature.
- **Signed bytes:** take the QR text, remove `,"sig":"…"`, keep the closing `}`. Sign/verify those exact bytes. Never re-encode JSON before verifying.
- Times: `YYYY-MM-DDTHH:MM:SS+05:00` (Pakistan time, seconds). Coordinates: 5 decimals.
- The verifier rejects texts over 600 characters, a missing or duplicate `sig`, or a wrong `v`/`t`.

## Payloads

| QR | Fields in order | Signed by |
| --- | --- | --- |
| Registration `reg` | `v`, `t`, `op`, `nm`, `pl`, `pk` | Operator (self-signed) |
| Site `site` | `v`, `t`, `sc`, `nm`, [`lat`, `lng`, `r`], [`g`], [`qv`], `pk` | Engineer |
| Trip `trip` | `v`, `t`, `sc`, `op`, `pl`, `ts`, [`lat`, `lng`, `acc`, `mock`], `n` | Operator |
| Receipt `rcpt` | `v`, `t`, `sc`, `tk`, `op`, `pl`, `ex`, `n`, [`d`] | Engineer |

`g` is `r` (record only) or `e` (enforce) when the GPS check is on; `qv` is the trip QR validity in minutes when the engineer changes it from 5. After changing either, each operator scans the site QR again.

`[…]` = only when present (GPS on). Formats: `op` `[A-Z0-9-]{1,16}`, `pl` `[A-Z0-9-]{2,16}`, `sc` `[A-Z]{2,6}`, `n` 16 lowercase hex, `tk` like `STE-07`, `pk` base64 of the 32-byte Ed25519 public key.

Example trip QR:

```json
{"v":1,"t":"trip","sc":"STE","op":"OP-014","pl":"LES-4521","ts":"2026-12-02T12:30:16+05:00","n":"a8f3c2d91b4e7f60","sig":"<88 chars>"}
```

## Check order on the engineer phone

Stops at the first failure; the failure name is logged in `failed_scans`.

1. Readable trip QR → else `unreadable`
2. `sc` is this site → else `otherSite`
3. Operator known → else `notRegistered`
4. **Check 1** signature → `badSignature`
5. **Check 2** active → `inactive`; plate matches → `plateMismatch`
6. **Check 5** not more than 2 min ahead of scan time → `clockAhead`
7. **Check 3** not older than 5 min → `tooOld`
8. **Check 4** (op, n) never used → `reused`
9. Enforce only: GPS present → `gpsMissing`; not mocked → `gpsMocked`; accuracy ≤ 50 m → `gpsWeak`; **check 6** operator in site area → `operatorOffSite`; **check 7** engineer in site area → `engineerOffSite`, phones ≤ 100 m apart → `phonesTooFar`

## Ticket chain

`hash = sha256(prevHash \n dayKey \n ticketNo \n scanAtIso \n rawQr)`; the first ticket's `prevHash` is 64 zeros. `verifyChain` runs after a backup restore and from Admin.
