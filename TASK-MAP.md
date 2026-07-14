# Fambam — engagement task map

Recommended path through **30** work items: **Welcome** (portal intro) plus **29** `FB-Wxx-yy` tickets. Open each on the **Internship Portal**.

**Environment (Docker, OS, `submissions/`):** [DEV-ENVIRONMENT.md](DEV-ENVIRONMENT.md) · **Product + personas:** [PROJECT-INTRODUCTION.md](PROJECT-INTRODUCTION.md)

**OS:** Acceptance criteria are the same on **macOS** and **Windows**; install commands and paths often differ — read **[DEV-ENVIRONMENT.md — macOS and Windows](DEV-ENVIRONMENT.md#macos-and-windows)** before **FB-W01-01** (and whenever a ticket uses Unix-only examples).

## How to use this map

- **Order:** Work top to bottom unless your lead assigns a parallel track.
- **Depends on:** Minimum prior outputs you should have before starting; you can skim earlier engagement notes anytime.
- **Phase:** Foundation → Application security + detection → Cloud + auth → Supply chain + capstone.

| # | Ticket | Area | Phase | Depends on (minimum) |
|---|--------|------|-------|----------------------|
| — | Welcome | Onboarding | Program intro + video (portal) | — |
| 1 | FB-W01-01 | Foundation | Toolchain + LocalStack | Welcome (read) |
| 2 | FB-W01-02 | Foundation | Persona walk + API map | W01-01 |
| 3 | FB-W01-03 | Foundation | External recon + OAuth inventory | W01-01 |
| 4 | FB-W02-04 | Foundation | API fuzzing + Postman collection | W01-01, W01-02, W01-03 |
| 5 | FB-W02-05 | Foundation | Leaked bundle secrets (5-phase) | W01-01, W02-04 helpful |
| 6 | FB-W03-06 | Application | XSS engagement | W02-04 |
| 7 | FB-W03-07 | Application | SQLi engagement | W02-04 |
| 8 | FB-W03-08 | Application | Ship W3 fixes (PR) | W03-06, W03-07 |
| 9 | FB-W04-09 | Application | IDOR | W02-04, W03-06 (chaining context) |
| 10 | FB-W04-10 | Application | Sigma + Splunk (detect your attacks) | W03-06, W03-07, W04-09 |
| 11 | FB-W04-11 | Application | Ship W4 fixes (middleware) | W04-09, W04-10 (notify detection) |
| 12 | FB-W05-12 | Cloud | Leaked AWS key → S3 | W01-01, W02-05 |
| 13 | FB-W05-13 | Cloud | IAM enum (Pacu) | W05-12 |
| 14 | FB-W05-14 | Cloud | SSRF → IMDS narrative | W05-12 |
| 15 | FB-W06-15 | Cloud | Lambda PassRole escalation | W05-12, W05-13 |
| 16 | FB-W06-16 | Cloud | Prowler posture report | W05-12, W05-13, W06-15 |
| 17 | FB-W07-17 | Auth | OAuth / redirect_uri | W01-03, W02-05 |
| 18 | FB-W07-18 | Auth | JWT attacks | W01-01, W01-02 |
| 19 | FB-W07-19 | Auth | Ship auth fixes + threat model | W07-17, W07-18 |
| 20 | FB-W08-20 | Detection | Sigma program + dashboards | W04-10, W05–W07 notes |
| 21 | FB-W08-21 | Detection | Tabletop IR | W08-20, W03-08 |
| 22 | FB-W09-22 | Supply chain | OSV + Trufflehog | W01-01, W02-05 |
| 23 | FB-W09-23 | Supply chain | Terraform / Checkov / tfsec | W01-01, W06-16 |
| 24 | FB-W10-24 | Capstone | Multi-step kill chain writeup | W03–W07 completed |
| 25 | FB-W10-25 | Capstone | STRIDE threat model | W10-24, W07-19 |
| 26 | FB-W11-26 | Red team | Plan + ROE | W01–W10 |
| 27 | FB-W11-27 | Red team | Execution | W11-26 |
| 28 | FB-W12-28 | Reporting | IR report (defender view) | W11-27 |
| 29 | FB-W12-29 | Reporting | Red Team Report (program finale) | W10-24, W11-27 |

## Workstream spine

**Welcome** → **Recon (W01–W02)** → **Application testing (W03)** → **Remediation + detection (W04)** → **Cloud abuse (W05–W06)** → **Auth hardening (W07)** → **Detection at scale (W08)** → **Supply chain + IaC (W09)** → **Synthesis + red team + reports (W10–W12)**.
