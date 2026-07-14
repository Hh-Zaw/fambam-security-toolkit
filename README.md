# Fambam — Cloud Security Engagement

**Fambam** is a consumer SaaS product. This repository is the **engagement workspace** for the cloud security workstream: product context, local runtime (Docker), and deliverables under `submissions/`.

Work items (**FB-Wxx-yy**) are assigned on the **Internship Portal**. Clone this repo once, run the stack locally, and follow the [task map](TASK-MAP.md) unless your lead reprioritizes.

> **Authorized scope only.** Personas, credentials, and scenarios here are pre-seeded for this engagement. Do not test real customers, production systems, or third parties outside the environment described in [DEV-ENVIRONMENT.md](DEV-ENVIRONMENT.md).

---

## Reading order

1. **This file** — quick start and repo overview
2. **[PROJECT-INTRODUCTION.md](PROJECT-INTRODUCTION.md)** — product context, personas, working agreements
3. **[DEV-ENVIRONMENT.md](DEV-ENVIRONMENT.md)** — Docker stack, macOS/Windows notes, `submissions/` layout
4. **[TASK-MAP.md](TASK-MAP.md)** — all **30** work items, recommended order and dependencies

---

## Quick start

1. **Clone** with the **deploy token** from the **Internship Portal** (token format and security notes: [DEV-ENVIRONMENT.md — Repository access](DEV-ENVIRONMENT.md#repository-access-reference)):

```bash
git clone https://gitlab+deploy-token-5:<TOKEN_FROM_INTERNSHIP_PORTAL>@git.mvp.studio/fambam/fambam.git fambam
cd fambam
```

2. **Start the stack** from the repo root:

```bash
docker compose pull
docker compose up -d
docker compose ps
```

3. **Verify**
   - App: [http://localhost:5300](http://localhost:5300)
   - AWS (LocalStack, profile `fambam`): `aws --profile fambam --endpoint-url=http://localhost:4566 s3 ls`
4. Complete **FB-W01-01** on the **Internship Portal** (tooling, AWS profile, stack checks) before later tickets.

Stop the stack: `docker compose down` (add `-v` only to reset volumes). Full Docker details: [DEV-ENVIRONMENT.md — Docker stack](DEV-ENVIRONMENT.md#docker-stack-recommended).

---

## Documentation

| Document | What it covers |
|----------|----------------|
| **[PROJECT-INTRODUCTION.md](PROJECT-INTRODUCTION.md)** | Product context, working agreements, seeded accounts |
| **[DEV-ENVIRONMENT.md](DEV-ENVIRONMENT.md)** | Repository access, Docker stack, macOS/Windows notes, `submissions/` layout |
| **[TASK-MAP.md](TASK-MAP.md)** | All **30** work items — recommended order and dependencies |

---

## What runs in Docker

Four services (UI + AWS/Azure/GCS sandboxes). Full table and verify steps: [DEV-ENVIRONMENT.md — Docker stack](DEV-ENVIRONMENT.md#docker-stack-recommended).

Runtime uses the **published UI image**, not a local `fambam-ui` source tree. Use a separate application repo clone when a ticket requires code changes and pull requests.

---

## Repository layout

```text
fambam/
├── README.md
├── PROJECT-INTRODUCTION.md
├── DEV-ENVIRONMENT.md
├── TASK-MAP.md
├── docker-compose.yml
└── submissions/              ← per ticket: submissions/FB-Wxx-yy/
```

Example deliverable: `submissions/FB-W01-01/engagement-notes.md` (paths on the **Internship Portal** are authoritative).

---

## Seeded accounts

Pre-issued personas for local sign-in — do not create new accounts. Full table with roles and notes: [PROJECT-INTRODUCTION.md — Pre-issued accounts](PROJECT-INTRODUCTION.md#pre-issued-accounts-do-not-sign-up).

---

## Workstream overview

Full backlog and phase dependencies: [TASK-MAP.md — Workstream spine](TASK-MAP.md#workstream-spine).

---

## Support

Stuck on environment access, broken images, scope, or personas? Open a ticket on the **Engineer Portal**: `#mvp-studio-tech-community` (include your ticket ID and what you tried).

---

## Remote

```text
https://git.mvp.studio/fambam/fambam
```

Use the deploy token from the **Internship Portal**. Do not commit tokens or store them under `submissions/`.
