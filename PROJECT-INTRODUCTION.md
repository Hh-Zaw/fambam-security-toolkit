# Fambam — Project Introduction

> **Read after [README.md](README.md).** Product context, engagement scope, seeded accounts, and how work items are structured. Tickets live on the **Internship Portal**; this repo holds docs, Docker, and deliverables under `submissions/`. Setup steps: [README.md — Quick start](README.md#quick-start).

---

## The company

**Fambam** is a 50-person platform team behind [fambam.com](https://fambam.com) — an open career network where engineers build verified skill and experience portfolios across web, web3, and AI ecosystems. We run the production app at `app.fambam.com`, a staging cluster at `dev.fambam.com`, and a learning platform at `learn.fambam.com`.

Stack at a glance:

| Layer | What we run |
| ----- | ----------- |
| Frontend | Next.js 14 (App Router) — `fambam-ui` |
| Backend API | NestJS + MongoDB — `tui-app-api` |
| Realtime | Socket.IO — `rtm-dev.fambam.com` |
| Cloud | AWS (ap-southeast-1) — S3, IAM, Lambda, CloudTrail, SQS |
| Storage | Mongo (Atlas + self-hosted), Redis (cache), Azure Blob (assets) |
| Auth | Multi-provider OAuth (Google, GitHub, Discord, Steam, Telegram, …) |
| Observability | Sentry (errors), Splunk (security/audit), CloudWatch (infra) |

---

## Your engagement

You are on the **cloud security workstream** as an individual contributor. **30 work items** (`FB-Wxx-yy`) are assigned on the **Internship Portal**; recommended order and dependencies are in [TASK-MAP.md](TASK-MAP.md).

Over **12 weeks** you will:

1. Stand up your security engineering environment (W1).
2. Recon the Fambam surface like an external attacker would (W1–W2).
3. Run **offensive engagements** against local staging — find issues, prove impact, write fixes, ship PRs where required (W3–W6).
4. Run **detection engineering** — Sigma rules, Splunk queries, dashboards (W4–W8).
5. Execute a **cloud security audit** of the AWS-shaped sandbox (Prowler, Pacu) (W5–W6).
6. Deliver a **red-team engagement** end-to-end — recon, exploit chain, report (W10–W12).
7. Submit a written readout summarizing findings (W12).

Each ticket is assigned by a named reviewer whose guidance is written into the ticket body — **Shadow** (offensive), **Victor** (detection), **KJ** (AppSec). Use **Internship Portal** ticket comments only when you need to escalate; do not expect a daily standup channel for this workstream.

---

## Working agreements

- **Order:** Follow [TASK-MAP.md](TASK-MAP.md) unless your lead reprioritizes. Weekly buckets are planning guidance, not hard deadlines.
- **Definition of Done:** Every ticket has explicit acceptance criteria on the **Internship Portal**. Submit `submissions/<ticket-id>/engagement-notes.md` (and a PR when the ticket ships code). Borderline submissions may go to async review by the assignee's lead.
- **Engagement notes:** Treat every `engagement-notes.md` as a client-ready report — evidence, commands, impact, and remediation.
- **PR discipline:** `feat/`, `fix/`, `chore/` prefixes; one logical change per commit. When a ticket requires a code fix, open a PR against the application repo named on the **Internship Portal** (typically `fambam-ui` or related services).
- **Comms:** Stuck on environment access, broken images, or scope? Open a ticket on the **Engineer Portal**: `#mvp-studio-tech-community` (include your ticket ID and what you tried).

---

## Pre-issued accounts (do not sign up)

> **Do not** create new accounts on `dev.fambam.com` or the local stack. Sign-ups write records into shared staging data and affect other engineers.
>
> Use the **pre-issued personas** below. They are seeded in the local SQLite store bundled with the staging image.

| Persona | Email | Password | Role | Notes |
| ------- | ----- | -------- | ---- | ----- |
| **Anonymous** | — | — | Visitor | Fresh incognito window. |
| **Jane Doe** | `jane.doe@example.com` | `SeededPass-Intern!` | Regular user | Standard member. |
| **Bob Smith** | `bob.smith@example.com` | `SeededPass-Intern!` | Regular user | Standard member. |
| **Mia Nguyen** | `mia.nguyen@example.com` | `SeededPass-Intern!` | Premium user | Premium tier; billing fields in scope for some tickets. |
| **Admin Alice** | `admin@fambam.com` | `SeededPass-Admin!` | Admin | **Shared** staging admin — do not change the password. |

**Sign-in:** use the staging auth endpoint (`/api/auth/training-login`) or the in-app form. The local stack validates against seeded SQLite users; production OAuth (Google, GitHub, Discord, …) is not invoked, so you will not consume real provider sessions.

Need an additional persona for a specific engagement? Open a ticket on the **Engineer Portal**: `#mvp-studio-tech-community` with ticket ID and justification.

Local runtime (Docker services, start/stop commands): [DEV-ENVIRONMENT.md](DEV-ENVIRONMENT.md).

---

## What is real vs simulated

| Thing | Real or simulated? |
| ----- | ------------------- |
| `fambam-ui` codebase (in published image) | **Real** — same lineage as production builds. |
| Known issues in scope (XSS, SQLi, IDOR, leaked secrets) | **Real behavior** in the staging overlay — exploitable with standard tools. |
| Dashboard sample data | **Representative UAT-style data** so the product surface feels live. |
| Authentication | **Sandboxed** — local SQLite; pre-issued personas only. |
| Sign-up flows | **Disabled locally.** UI may render controls; actions return a message to use a pre-issued persona. |
| AWS API calls from the app | Route to **LocalStack** only. Keys surfaced in static assets apply to the local endpoint, not production. |
| Email / Telegram / Discord webhooks | **No-ops** in local staging — no outbound notifications. |

Authorized testing is limited to this stack and assets described on the **Internship Portal**. Do not probe production tenants, `app.fambam.com` production, or third parties outside scope.

---

## Tooling (FB-W01-01)

Your first work item covers roughly **20 tools** across foundation, offensive AppSec, recon, cloud, and detection clients. The authoritative list and install steps are on the **Internship Portal** under **FB-W01-01**.

Splunk is typically a **shared UAT instance** (not installed per laptop). Connection details and read-only credentials are provided on the **Internship Portal** or in materials attached to **FB-W01-01** — do not commit them to this repo.

---

## How tickets are structured

Every **Internship Portal** ticket follows the same shape. Open **FB-W01-01** as the reference.

```text
Frontmatter (machine-readable)
──────────────────────────────
  reporter:   who assigned the work
  priority:   P1 / P2 / P3
  estimate:   hours
  prerequisites: prior ticket IDs

Body
────
  ## Description          — context, in the assigner's voice
  ## Acceptance Criteria  — measurable conditions for done
  ## Required Tools        — what must be installed
  ## Definition of Done    — artifacts + paths (usually submissions/)
  ## Reviewer notes        — guidance from Shadow / Victor / KJ (always visible)
  ## Remediation phase     — attack tickets: find → patch → verify
  ## Engagement context    — related tickets, business relevance
  ## Estimate              — hours; flag if you expect significant overrun
```

Reviewer notes are **always visible** — there is no gated hint ladder.

Deliverable paths on the **Internship Portal** override anything abbreviated here.
