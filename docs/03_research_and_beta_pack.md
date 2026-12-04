# Dumper Ticket — research and beta pack

2026-12-03 · Danger Khan

## Plan at a glance

This pack takes the apps from beta to a paper and, if the results hold, to a company pilot within about six months.

![beta to pilot · 4 phases, 2 gates](img/beta_to_pilot_plan.png)

Months count from the day the work starts; set real dates once the ethics committee's timing is known. The sections below hold the paper draft, the beta protocol and metrics, the consent form, the data plan and the pilot terms.

## Paper draft: title, abstract and introduction

The paper is written in IMRaD order. Every number in square brackets below is a gap to fill from the beta; none of the results are invented.

### Working title

Signed QR trip tickets that work offline: design and field beta of a two-app dumper haulage record for construction sites in Khyber Pakhtunkhwa

### Abstract (shell, about 250 words)

Dumper trips on many construction sites are still counted on paper slips or by tally, which makes payment disputes and padded trip counts hard to settle. This paper presents Dumper Ticket, a pair of Android apps that record each trip as a digitally signed QR exchange between the operator's phone and the site engineer's phone, with no internet, server or extra hardware. Each trip QR carries an Ed25519 signature, a one-time code and a timestamp, and is accepted only if five offline checks pass. A receipt QR returns the ticket number to the operator, so both sides hold matching records. The operator app was deliberately reduced to one main action for low-literacy users, while GPS, load estimation, anomaly flags and Bluetooth load sensors sit in the engineer app as switchable modules. A [N]-day beta at [n] sites with [n] operators and [n] engineers recorded [n] trips. Median scan-to-ticket time was [x] s, [x]% of scans were refused, mostly for [reason], and the app record matched the reference count within [x]%. Operators scored the app [x] on the System Usability Scale, engineers [x]. The results suggest that signed offline QR exchange can give low-connectivity sites a verifiable trip record at almost no cost.

**Keywords:** construction logistics; earthwork haulage; QR code; digital signature; offline mobile app; low-literacy users

### 1. Introduction

Counting haul trips is where earthwork payments start, and the count is often wrong. Mining studies comparing truck-count volumes with surveyed volumes report gaps of several percent, caused by partial loads, material stuck in the body and record keeping [1], [2]. In construction, inaccurate measurement of loose materials is linked to cost overruns, and sampling methods have been proposed to check deliveries on site [3], [4].

Digital alternatives exist but mostly assume connectivity or dedicated hardware. E-ticketing on highway paving projects cut ticket retrieval time and let inspectors compare planned and delivered tonnage [5]. GNSS vehicle tracking fused with weighbridge records can generate delivery notes automatically [6]. RFID and GPS truck tracking [7], fleet monitoring platforms [8] and dump-truck sensing for earthwork traceability [9] follow the same pattern. Low-cost IoT devices [10] and load-cell weighing [3], [11] measure payload, and automated systems estimate earthmoving productivity [12].

QR codes are already used to track materials and deliveries, sometimes tied to blockchain smart contracts [13], to GPS in a material-tracking procedure [14], or to transporter authentication and proof of delivery [15]. QR codes are cheap and readable by any phone camera, though they have weaker data-carrier properties than RFID or NFC [16]. On the detection side, streaming and multi-model methods flag fraud and anomalies in goods transport [17], [18], and GPS trajectories reveal anomalous routes [19].

What is missing is a method for sites with no reliable signal, no server and workers who may not read well. Most systems above upload data to a central service, or need a sensor on each truck. This paper asks whether two ordinary phones exchanging signed QR codes can produce a trip record that both sides trust.

The contributions are:

1. An offline two-phone protocol: signed trip QR, five local checks, and a signed receipt QR, so both phones hold the same ticket.
2. A role-split interface: a one-button operator app and a full engineer app, designed for low-literacy users.
3. A switchable extension design: GPS same-site check, load and cost, anomaly flags and Bluetooth load sensors, which stay off until a site turns them on.
4. A field beta at construction sites in Khyber Pakhtunkhwa, Pakistan, measuring speed, refusals, record accuracy and usability.

## Paper draft: system design and methods

### 2. System design

**2.1 Roles.** Each site has one Site Engineer phone and many Dumper Operator phones. Each operator phone is registered once and tied to one dumper plate. The engineer holds the whole site's record; each operator holds only their own trips.

**2.2 Protocol.** Registration swaps public keys. The operator's registration QR carries name, ID, plate and public key, and the engineer's site QR carries the site's public key. Every trip then uses two QR codes:

| Step | QR content | Signed by | Checked by |
| --- | --- | --- | --- |
| Trip QR, shown at the exit | Operator ID, plate, time made, one-time code | Operator key (Ed25519) [20] | Engineer phone |
| Receipt QR, shown back | Ticket number, exit time, operator ID, the same one-time code | Site key | Operator phone |

The engineer phone accepts a trip QR only if five checks pass: valid signature, operator registered and active, under 5 minutes old, one-time code never seen, and the operator's clock no more than 2 minutes ahead. Tickets are numbered STE-01, STE-02 and so on, restarting each day.

**2.3 Threat model.**

| Threat | Defence |
| --- | --- |
| Showing the same QR twice, or a screenshot of it | One-time code is refused the second time |
| Making QRs early and saving them | 5-minute limit |
| Forging or editing a QR | Signature fails |
| Another driver using someone's trips | Key lives in one phone, tied to one plate |
| Changing the phone clock | Clock check against the engineer's phone |
| Making a QR away from the site | GPS same-site check, when switched on |
| Deleting or editing tickets on the engineer phone | Operators hold signed receipts, and Admin changes are logged |

**2.4 Interface for low-literacy users.** Text-heavy interfaces are hard for first-time low-literacy users, and graphics, few words and the local language help [21]–[24]. The Operator app therefore has one main action (Trip QR), large targets, icons beside every label, today's trips as large ticket numbers, and a single "PDF of all my trips" button. With GPS on, it shows only an In site or Off site sign. Everything else lives in the Site Engineer app.

**2.5 Switchable modules (engineer app).** Each module ships off and is turned on per site:

- GPS same-site check: Off, Record only, or Enforce
- Offline map: OpenStreetMap vector tiles of Khyber Pakhtunkhwa, loaded once as a file
- Load and cost: tonnes, cubic metres and cost per trip, from a fill-level tap or a sensor
- Record checks: rule-based flags (short cycles, odd hours, load mismatch, repeated refusals) and a 0–100 risk score per operator
- Sensors: an ESP32 with HX711 load cells over Bluetooth [11], or imported telemetry and weighbridge files

**2.6 Implementation.** Both apps come from one Flutter project as two Android flavours, targeting Android 16. Data sits in on-device SQLite, and keys in Android secure storage. Release builds declare no internet permission.

### 3. Evaluation method

The beta is a single-group field study with mixed methods. The app's record is compared with the site's existing record, and operators and engineers are surveyed and interviewed. It asks four questions:

1. **Speed:** how long does the exit exchange take, and does it queue dumpers at the gate?
2. **Integrity:** how often are QRs refused and why, and does any attack in a scripted test get through?
3. **Accuracy:** how closely does the app's daily trip count match the site's reference count?
4. **Usability:** can operators use the app without help, and how do both groups rate it?

For accuracy, daily counts from the app and the reference are compared with a Bland–Altman plot. Times are reported as median and interquartile range. Usability scores are reported as a mean with a 95% confidence interval against the common benchmark of 68 [25], [29]. Interviews are coded by theme.

## Paper draft: results, discussion and where to publish

### 4. Results (tables to fill from the beta)

| Beta at a glance | Value |
| --- | --- |
| Sites, days | [ ], [ ] |
| Operators, engineers | [ ], [ ] |
| Trips recorded | [ ] |
| Scans refused | [ ] ([ ]%) |
| Median exit exchange, QR opened to ticket saved | [ ] s (IQR [ ]–[ ]) |

| Refusal reason | Count | Share |
| --- | --- | --- |
| Signature failed | [ ] | [ ]% |
| Operator not registered or inactive | [ ] | [ ]% |
| QR older than 5 minutes | [ ] | [ ]% |
| QR used before | [ ] | [ ]% |
| Phone clock wrong | [ ] | [ ]% |

| Scripted attack | Tries | Accepted (target 0) |
| --- | --- | --- |
| Screenshot shown again | 20 | [ ] |
| QR older than 5 minutes | 20 | [ ] |
| Edited QR text | 20 | [ ] |
| QR from an unregistered phone | 20 | [ ] |
| Operator clock set 10 minutes ahead | 20 | [ ] |

| Usability | Operators | Engineers |
| --- | --- | --- |
| SUS, mean (95% CI) | [ ] | [ ] |
| UMUX-LITE, mean | [ ] | [ ] |
| Tasks done without help | [ ]% | [ ]% |

Accuracy goes in one Bland–Altman figure: the app's daily count minus the reference count, plotted against their mean, with the mean difference and 95% limits of agreement.

### 5. Discussion points

- **What a ticket proves.** A signed ticket proves that a registered phone was at the exit at a time. It does not prove the dumper was full. That gap is why load, sensors and record checks exist as modules.
- **Trust between both sides.** Operators keep signed receipts, so the engineer's record can be checked by the operator too. This differs from one-sided e-ticketing [5] and server-side delivery notes [6].
- **Cost.** It needs only the phones people already carry, compared with GNSS units, RFID readers or weighing hardware [3], [6], [7].
- **Design for low literacy.** Compare the operator results with published findings [21], [24].

### 6. Limitations

- One region, few sites and a short beta
- People may behave better while being studied
- The reference count may itself be wrong
- An engineer and an operator working together can still fake trips
- Shared or borrowed phones break the one-phone, one-plate rule

### Where to submit

| Venue | Type | Why it fits |
| --- | --- | --- |
| ITcon (Journal of Information Technology in Construction) | Open-access journal | Construction IT, published earthmoving productivity work [12] |
| ISARC (International Symposium on Automation and Robotics in Construction) | Conference | Haul-truck tracking appeared here [7]; a short paper suits early results |
| Buildings or CivilEng (MDPI) | Open-access journals | Published related QR-and-GPS material tracking [14] and dump-truck traceability [9]; fast review but fees apply |
| Automation in Construction | Top journal | Highest bar; aim here once a multi-site study exists [10], [13] |

A practical order is a conference paper on the protocol and early beta, then a journal paper on the full beta. Both strengthen a master's scholarship application in construction IT or engineering management.

## Beta protocol

The beta runs for 4 weeks at one or two sites, in parallel with the site's current records. Nobody is paid from the app's records during the beta, so an app error can't cost anyone money.

| Item | Plan |
| --- | --- |
| Sites | 1 or 2 active sites near Peshawar with daily dumper haulage and an engineer willing to take part |
| Engineers | 1 per site, plus a backup person who can hold the phone on days off |
| Operators | 10 to 20 per site, aged 18 or over, each with their own Android 6 or newer phone with a camera |
| Reference record | The site's existing slips, gate register or weighbridge log, kept exactly as now |
| Ethics | Approval from a university research ethics committee before anyone is enrolled; a faculty supervisor as co-author helps here |
| Play closed test | Beta participants can be the 12+ closed testers; the 14 days fit inside the 4 weeks |

**Week 0: setup**

1. Explain the study to each person in Pashto or Urdu, read the consent form aloud, and collect consent.
2. Install both apps, register every operator and fix each plate. This takes about 30 minutes per person, including a practice trip.
3. Record a baseline: count dumpers waiting at the gate for 2 hours on 2 days.

**Weeks 1 to 4: daily use**

1. Every exiting dumper does the QR exchange. The old record carries on as usual.
2. The researcher reconciles the app's count with the reference count each evening and notes every difference and its cause.
3. The gate queue is observed for 2 hours on 2 days each week.
4. In week 2, the research team runs the scripted attacks on their own test phones, never a participant's.

**End of week 4: feedback**

1. SUS and UMUX-LITE questionnaires in Urdu, read aloud to operators who prefer it. Translate and back-translate the items first [27], [28].
2. Three observed tasks per operator: make a trip QR, scan the receipt, download the PDF.
3. Short interviews (10 to 15 minutes) with the engineers and 6 to 8 operators.

One week after the beta, export the anonymised data (see the data management plan) and remove any test accounts.

## Metrics

Each metric has a proposed target. Agree on the targets with the site and supervisor before week 1, so the results can't be read to suit.

| Question | Metric | How it's measured | Proposed target |
| --- | --- | --- | --- |
| Speed | Exit exchange time, QR opened to ticket saved | App log timestamps | Median 20 s or less |
| Speed | Dumpers waiting at the gate | 2-hour counts, against the week-0 baseline | No rise |
| Integrity | Genuine trips refused | App refusal log, checked by hand | 5% or less after week 1 |
| Integrity | Scripted attacks accepted | Attack test sheet | 0 of 100 |
| Accuracy | Daily count, app minus reference | Evening reconciliation, Bland–Altman | Mean difference within ±2% |
| Accuracy | Trips on the reference with no ticket | Evening reconciliation | 1% or less |
| Usability | Operator tasks done without help | Observed tasks | 80% or more |
| Usability | SUS score | Questionnaire [25], [26] | Operators 68 or more; engineers 75 or more |
| Reliability | Records lost or corrupted | App logs and backups | None |
| Adoption | Testers still opted in | Play Console | 12 or more for 14 days in a row |

A SUS score of 68 is the usual average across products [29]. Scores above it count as better than average usability [25].

## Consent form

Use this for operators and engineers. Translate it into Urdu and Pashto, then have someone else translate it back into English to check the meaning. Read it aloud to anyone who prefers that. A person who can't sign can give a thumbprint, with a witness who isn't from the company.

### Information for participants

**Study:** Testing the Dumper Ticket apps at construction sites

**Researcher:** Engr. Imaad Ullah Khan Yameen · yameenimaad@gmail.com · Phone: ____________

**Ethics committee contact:** ____________

**What is this study?** We are testing two phone apps that record each dumper trip with a QR code. We want to know if they are quick, correct and easy to use.

**What will I do?** For 4 weeks you use the app at the site exit, as well as the normal record. At the end we ask you some questions, which take about 15 minutes. We may ask you to show us three things on the app.

**Will this change my pay?** No. Your pay is worked out from the normal record, exactly as now.

**Do I have to take part?** No. Saying no is fine and nobody at the company will be told who said no. You can stop at any time, without giving a reason. If you stop before ____________ (date), we delete your study data.

**What information is used?** Your trip times and ticket numbers from the app, and your answers to our questions. If the site turns on the GPS check, whether each trip QR was made at the site. Your name and plate are replaced with a code (for example OP07) before we study the data.

**Who sees it?** Only the research team sees the list linking codes to names. Reports and papers show only totals and codes, never names or plates.

**Risks and benefits.** The risk is small. The app records trips, as the paper record already does. There is no direct benefit to you, but the results may make trip records fairer for drivers and sites.

### Consent

Tick or mark each box:

- [ ] The study was explained to me in a language I understand.
- [ ] I could ask questions, and they were answered.
- [ ] I know that taking part is my choice and my pay will not change.
- [ ] I know I can stop at any time without giving a reason.
- [ ] I agree that my trip records and answers can be used with my name replaced by a code.
- [ ] I agree to a short interview. (Optional: leave blank to say no.)

|  | Participant | Witness (if thumbprint) | Researcher |
| --- | --- | --- | --- |
| Name |  |  |  |
| Signature or thumbprint |  |  |  |
| Date |  |  |  |

## Data management plan

The study keeps names and plates apart from the data from day one. Only an anonymised dataset is ever shared.

| Data | Source | Identifies a person? | Protection | Kept until |
| --- | --- | --- | --- | --- |
| Trip tickets: times, ticket numbers, refusals | App export (CSV) | Yes, until names and plates are coded | Coded before analysis | Anonymised copy: 5 years |
| GPS in site / off site | App export, only if GPS was on | Yes, as places and times | Exported only as in site or off site, never as coordinates | Same as tickets |
| Reference record copies | Site slips or register | Yes | Photographed, then coded the same way; photos deleted after coding | Coded copy: 5 years |
| Code key: codes, names and plates | Researcher | Yes | One password-protected file on an encrypted laptop, kept apart from the data | Deleted 12 months after the beta, or when the paper is accepted if sooner |
| Questionnaires and task results | Paper forms | Coded at the time | Locked away; typed in by code | Forms: 2 years; data: 5 years |
| Interview notes or audio | Interviews | Yes, as a voice | Audio deleted after transcription; transcripts coded | Transcripts: 5 years |
| Signed consent forms | Participants | Yes | Locked away, apart from all data | As the ethics committee requires |

**Rules**

- Times in the shared dataset become days and hours from the start of the beta, never calendar dates, so a site can't be named from them.
- Small groups get merged: if a table cell holds fewer than 5 people, combine it with another before publishing.
- Working files sit on an encrypted laptop with one encrypted backup drive. Personal data never goes to a cloud drive.
- The company gets its own site records, as it does now, but never questionnaire answers or interview words linked to a person.
- **Sharing:** after the paper is accepted, put the anonymised dataset and analysis scripts on Zenodo under CC BY 4.0, and link it in the paper's data availability statement.
- **Law and ethics:** follow Pakistani law in force and the approving committee's rules. Recheck data protection rules before the beta starts, as they may have changed.

## Company pilot path

A company pilot follows only if the beta meets its targets and both engineers and operators want to keep the apps. Settle ownership and data rules in writing before any company site starts.

**Go criteria from the beta**

- Speed, integrity and accuracy targets met (see Metrics)
- Operator SUS 68 or more, and most operators completed tasks without help
- No records lost
- The site engineer and the company say in writing that they want to continue

**Pilot shape:** one company, 3 to 5 sites, 3 months, with the existing records kept as backup for the first month. Turn modules on one at a time, starting with GPS Record only, then load and cost.

**Points for the memorandum of understanding (MoU)**

| Topic | Proposed position |
| --- | --- |
| Scope | Named sites, number of phones, start and end dates |
| Records | The company owns its site's trip records; operators keep copies of their own trips |
| Research use | The developer may use anonymised totals for publication, under the consent forms |
| Publication | The company may review a draft for 30 days to remove confidential details, but can't block publication |
| Software ownership | The developer keeps copyright of the apps; the company gets a licence to use them for the pilot |
| New features | Who owns company-paid features is agreed case by case before work starts |
| Support | Response times, who trains new operators, how updates reach phones |
| Liability | Beta software; payment disputes are settled from the agreed record, not the app alone, until sign-off |
| Play listing | Stays on the developer's account, or is transferred to the company's account by agreement |
| Exit | Either side can end it with notice; the company keeps its exported records |

**Licence choice for the apps** (decide before the first company pilot):

- **Proprietary, all rights reserved:** keeps every option open for selling licences later. This is the simplest starting point.
- **Open core:** publish the QR protocol and Operator app as open source (Apache-2.0) and keep the engineer modules proprietary. This helps research credibility and adoption, but makes the operator side free for anyone to copy.

Either way, register the software's copyright with the Intellectual Property Organisation of Pakistan. Check that no dependency's licence conflicts with company use; this matters most for the Bluetooth library. Have a lawyer review the MoU before signing.

## References

The numbering follows first use in the paper draft. Entries 7, 8, 10, 11 and 13 to 19 show short titles, and entry 6 gives an English rendering of a Hungarian title. Pull the exact titles and DOIs from their links into a reference manager such as Zotero before submission.

1. Sihombing et al. (2025). [Analysis of Differences in Overburden Volume Calculation Results Based on Survey and Truck Count Method at PT Bina Sarana Sukses Job Site Manambang Muara Enim](https://consensus.app/papers/details/w:0be0cc60-77a3-4b18-9200-23d6588aaa76/?utm_source=claude_desktop). Journal of Geology and Exploration.
2. Hardianti et al. (2025). [Analisis Pengupasan Volume Overburden Menggunakan Data Joint Survey Dengan Data Truck Count Di PT. XYZ](https://consensus.app/papers/details/w:6199a851-68eb-4d3c-87d7-2b65d8c242ca/?utm_source=claude_desktop). Jurnal Ilmiah Teknik dan Sains.
3. Jadoon et al. (2025). [Smart IoT-enabled vehicle-mounted weighing system for real-time monitoring and quantification of loose construction materials](https://consensus.app/papers/details/w:b5d0fb1c-b6c3-496b-b43b-45b736ccc2ed/?utm_source=claude_desktop). Engineering, Construction and Architectural Management.
4. Anysz et al. (2018). [The control of the mass of an aggregates deliveries and its impact on the effectiveness of earthworks execution](https://consensus.app/papers/details/w:133a45eb-7ea7-4122-88c5-33a05a7d3487/?utm_source=claude_desktop). Scientific Review Engineering and Environmental Sciences.
5. Tripathi et al. (2022). [Analysis of E-Ticketing Technology for Inspection Performance and Practicality on Asphalt Paving Operations](https://consensus.app/papers/details/w:c872c16b-ac4a-47c1-8625-512109543048/?utm_source=claude_desktop). Transportation Research Record.
6. Pintér et al. (2026). [GNSS-based vehicle tracking and automatic delivery-note generation in a civil engineering system](https://consensus.app/papers/details/w:a320522b-0e1c-456a-9f2b-f0bdb198759d/?utm_source=claude_desktop) (English rendering of the Hungarian title). International Journal of Engineering and Management Sciences.
7. Montaser et al. (2013). [Tracking hauling trucks (short title)](https://consensus.app/papers/details/w:c49b4c21-26c6-402a-af55-94942a66b540/?utm_source=claude_desktop). ISARC.
8. Lee et al. (2026). [Intelligent fleet monitoring system (short title)](https://consensus.app/papers/details/w:7fe6d670-17ba-4465-9cf4-4aba27ba48ab/?utm_source=claude_desktop). Applied Sciences.
9. Takao et al. (2025). [Earthwork Traceability Management System Using Compaction History and Dump Truck Sensing Data](https://consensus.app/papers/details/w:19e44baa-3f0b-4957-95e4-ac7a73b0e7ff/?utm_source=claude_desktop). CivilEng.
10. Aguirre-Jofré et al. (2021). [Low-cost IoT monitoring of mining trucks (short title)](https://consensus.app/papers/details/w:050a18ab-6292-41c2-8ad2-77d69b92bf9a/?utm_source=claude_desktop). Automation in Construction.
11. Argyanti (2023). [Truck load monitoring with HX711 load cells (short title)](https://consensus.app/papers/details/w:c8f164e1-ce0a-4f9f-bffb-07060a1c2441/?utm_source=claude_desktop).
12. Ibrahim et al. (2014). [Automated productivity assessment of earthmoving operations](https://consensus.app/papers/details/w:01c95a1f-2f25-4aa2-8e4d-d9dc114dd0a1/?utm_source=claude_desktop). ITcon.
13. van Groesen et al. (2022). [QR codes, blockchain and smart contracts (short title)](https://consensus.app/papers/details/w:43805644-34f0-4d69-860f-4991f0b5ecdc/?utm_source=claude_desktop). Automation in Construction.
14. Ahmad et al. (2025). [Material tracking procedure with QR codes and GPS (short title)](https://consensus.app/papers/details/w:b6b54e61-f240-4f71-8852-54cb97aa45c8/?utm_source=claude_desktop). Buildings.
15. Renushe et al. (2026). [Smart QR transporter authentication and proof of delivery (short title)](https://consensus.app/papers/details/w:cdd6d021-171c-4140-975d-e7ca46d64d29/?utm_source=claude_desktop).
16. Blum et al. (2025). [Data carrier performance: RFID, NFC and QR (short title)](https://consensus.app/papers/details/w:ada26f85-993d-44cb-b52b-68374a73bd42/?utm_source=claude_desktop).
17. Białoń (2020). [Online stream monitoring for fraud detection in transport of goods (short title)](https://consensus.app/papers/details/w:23c32e42-3d72-4543-a87e-e9860624aa72/?utm_source=claude_desktop).
18. Oktay et al. (2021). [Multi-model anomaly detection on a logistics data stream (short title)](https://consensus.app/papers/details/w:9ed56080-6776-45ae-ba87-4d4d4c376dfa/?utm_source=claude_desktop). Expert Systems with Applications.
19. Wang et al. (2018). [Detecting anomalous trajectories from taxi GPS data (short title)](https://consensus.app/papers/details/w:70795168-a80d-4e7e-8327-d5dc94280fe6/?utm_source=claude_desktop).
20. Josefsson & Liusvaara (2017). [Edwards-Curve Digital Signature Algorithm (EdDSA), RFC 8032](https://www.rfc-editor.org/rfc/rfc8032). IETF.
21. Medhi et al. (2011). [Designing mobile interfaces for novice and low-literacy users](https://consensus.app/papers/details/w:b2c1e8b5-1325-4e3a-b4a7-651eaea1e804/?utm_source=claude_desktop). ACM Transactions on Computer-Human Interaction.
22. Islam et al. (2023). [Designing User Interfaces for Illiterate and Semi-Literate Users: A Systematic Review and Future Research Agenda](https://consensus.app/papers/details/w:252a095d-8959-4e02-908a-6e9d52c32684/?utm_source=claude_desktop). SAGE Open.
23. Srivastava et al. (2021). [Actionable UI Design Guidelines for Smartphone Applications Inclusive of Low-Literate Users](https://consensus.app/papers/details/w:337940c8-2f6a-4a45-bd27-d14e65dcc05f/?utm_source=claude_desktop). Proceedings of the ACM on Human-Computer Interaction.
24. Maqsood et al. (2026). [Design and usability evaluation of a bilingual (Urdu/English) child monitoring app for low-literacy parents](https://consensus.app/papers/details/w:fde1ba0b-4b98-490d-9b19-0c9a4ebc6287/?utm_source=claude_desktop). Kashf Journal of Multidisciplinary Research.
25. Bangor et al. (2008). [An Empirical Evaluation of the System Usability Scale](https://consensus.app/papers/details/w:a4cd87e7-a4eb-4070-b722-0fd8d797bd8e/?utm_source=claude_desktop). International Journal of Human-Computer Interaction.
26. Lewis (2018). [The System Usability Scale: Past, Present, and Future](https://consensus.app/papers/details/w:b8a9da11-b519-426c-9acb-097d171af46e/?utm_source=claude_desktop). International Journal of Human-Computer Interaction.
27. Gao et al. (2020). [Multi-Language Toolkit for the System Usability Scale](https://consensus.app/papers/details/w:926ab793-795f-4104-bf41-074e9501b2a6/?utm_source=claude_desktop). International Journal of Human-Computer Interaction.
28. Lewis (2018). [Measuring Perceived Usability: The CSUQ, SUS, and UMUX](https://consensus.app/papers/details/w:83b7328e-388a-439b-8b67-0b1d237d5127/?utm_source=claude_desktop). International Journal of Human-Computer Interaction.
29. Hyzy et al. (2022). [System Usability Scale Benchmarking for Digital Health Apps: Meta-analysis](https://consensus.app/papers/details/w:44f435ef-0c38-4a6d-a812-1a904254402a/?utm_source=claude_desktop). JMIR mHealth and uHealth.
