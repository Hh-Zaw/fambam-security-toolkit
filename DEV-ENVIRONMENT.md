# Dev environment — Docker, OS notes, deliverables

This file lives in the **engagement repository** you clone from GitLab. **Tickets** (FB-Wxx-yy) are assigned on the **Internship Portal**; commands and evidence go in this clone. First-time setup: [README.md — Quick start](README.md#quick-start).

| Doc | Purpose |
|-----|---------|
| **[README.md](README.md)** | Quick start, reading order, repo overview |
| **[PROJECT-INTRODUCTION.md](PROJECT-INTRODUCTION.md)** | Product, personas, access rules |
| **[TASK-MAP.md](TASK-MAP.md)** | 30-ticket backlog and dependencies |
| **This file** | Repository access, Docker, OS notes, `submissions/` layout |

First setup: complete **FB-W01-01** on the **Internship Portal** (tooling + clone + Docker).

## Repository access (reference)

Project: **`https://git.mvp.studio/fambam/fambam`** (private — **no** personal GitLab account required).

The **Internship Portal** publishes a **read-only deploy token**. Clone command and quick start: [README.md — Quick start](README.md#quick-start).

**Username** for this engagement: `gitlab+deploy-token-5`. **Token** only on the **Internship Portal** (maintainers: see `portal-lab-clone.secret.txt` locally — **gitignored**, do not push). **Do not** commit the token or put it in `submissions/`. See **FB-W01-01 → Step 0** on the **Internship Portal** for full security notes.

Expected layout after clone:

```text
fambam/
├── README.md
├── PROJECT-INTRODUCTION.md
├── DEV-ENVIRONMENT.md
├── TASK-MAP.md
├── docker-compose.yml
└── submissions/
```

## Docker stack (recommended)

From the **repository root** (folder with `docker-compose.yml` next to this file):

1. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/) (macOS / Windows).
2. Pull and start:

```bash
cd /path/to/fambam
docker compose pull
docker compose up -d
```

*(If your environment ships only `docker-compose.dist.yml`, use `docker compose -f docker-compose.dist.yml` instead.)*

3. Wait until services are healthy (~1–2 minutes first boot):

```bash
docker compose ps
```

4. Verify:

- App: [http://localhost:5300](http://localhost:5300) (and `curl -sI http://localhost:5300/`).
- AWS CLI (profile `fambam` per **FB-W01-01**): `aws --profile fambam --endpoint-url=http://localhost:4566 s3 ls` → expect **fambam-*** buckets.

5. Stop stack: `docker compose down` (add `-v` only if you want to wipe volumes / reset state).

### Services

| Service | Image | Port | Role |
|---------|--------|------|------|
| **fambam-ui** | `mvpstudionz/fambam-ui-staging:latest` | 5300 | Next.js web application (primary assessment target) |
| **localstack** | `mvpstudionz/fambam-cloud-aws:latest` | 4566 | AWS sandbox (S3, IAM, Lambda, …) |
| **fambam-cloud-azure** | `mvpstudionz/fambam-cloud-azure:latest` | 10000–10002 | Azure Blob sandbox |
| **fambam-cloud-gcs** | `mvpstudionz/fambam-cloud-gcs:latest` | 4443 | GCS sandbox |

**Note:** The `fambam-ui` service uses the image **`mvpstudionz/fambam-ui-staging:latest`**, not your local `fambam-ui` source tree. Use a source clone for **code + PR tasks**; use Docker for **runtime + LocalStack** for recon and W01-01 checks.

## macOS and Windows

All tickets share the **same acceptance criteria**. Copy-paste commands often show **macOS + Homebrew + bash** first. Use this section so **Windows** stays first-class.

### 1. Install strategy

| Approach | macOS | Windows |
|----------|--------|---------|
| CLI package manager | [Homebrew](https://brew.sh) (`brew install …`) | [winget](https://learn.microsoft.com/en-us/windows/package-manager/winget/) (`winget install …`), [Scoop](https://scoop.sh), or [Chocolatey](https://chocolatey.org) |
| Python tools (`pip3 install …`) | `pip3 install …` or `python3 -m pip install …` | `py -m pip install …` or `python -m pip install …` (use the same Python you run tasks with) |
| GUI | Burp: official installer | Same PortSwigger installer |
| Go tools (`subfinder`, `httpx`) | `brew install` or release `.zip` | Release `.zip` from GitHub, or `scoop install subfinder httpx` if available |

If a `winget` ID is missing or outdated, use the **vendor installer** or **Scoop** — passing `verify` output in your notes matters more than which manager you used.

### 2. Paths and files

| Concept | macOS / Linux | Windows |
|---------|----------------|---------|
| AWS CLI config | `~/.aws/config`, `~/.aws/credentials` | `%USERPROFILE%\.aws\config` and `credentials` (same INI format) |
| Temp directory | `/tmp/filename` | `%TEMP%\filename` or PowerShell `$env:TEMP\filename` |
| Home | `~` | `%USERPROFILE%` |
| Line endings in Git | repo may use LF | set `core.autocrlf` per team policy; editors should still show Markdown correctly |

### 3. Shell, `grep`, loops

- Tickets use **bash** snippets (`grep`, `for i in $(seq 1 50)`, `curl … | jq`).
- **Windows options:** (a) **Git Bash** (comes with Git for Windows), (b) **WSL2** (Ubuntu recommended for parity), (c) translate to **PowerShell** (e.g. `Select-String` instead of `grep`, `for ($i=1; $i -le 50; $i++) { … }`).
- Pick **one** shell for the engagement and document it in `engagement-notes.md` so reviewers can replay your commands.

### 4. Docker and `host.docker.internal`

Tickets such as **FB-W03-07** / **FB-W03-08** use:

`http://host.docker.internal:5300`

- **Docker Desktop (macOS & Windows):** `host.docker.internal` usually works as written.
- **Docker Engine on Linux:** add `--add-host=host.docker.internal:host-gateway` to `docker run`, or use your LAN IP to reach the host.

### 5. Wordlists (e.g. rockyou in **FB-W07-18**)

- Typical Kali path: `/usr/share/wordlists/rockyou.txt`.
- **Windows:** use WSL path if rockyou is installed there, or download a **legal copy** of the wordlist into e.g. `%USERPROFILE%\wordlists\rockyou.txt` and point `jwt_tool -d` at that path.

### 6. `zip` / `aws lambda` examples (**FB-W06-15**)

- On Windows, **Git Bash** or **WSL** match the Unix `zip` / `fileb:///tmp/...` examples best.
- Pure PowerShell needs different packaging (`Compress-Archive` produces different layout); prefer Git Bash/WSL for that ticket unless you adjust commands yourself.

### 7. Firefox + Burp

Same flow on both OS: proxy to `127.0.0.1:8080`, import Burp CA, capture HTTPS in **Proxy → HTTP History**.

### 8. Draw.io / threat-model diagrams (**FB-W07-19**, **FB-W10-25**)

**FB-W07-19** requires `docs/threat-models/auth.svg`; **FB-W10-25** requires `submissions/FB-W10-25/fambam-system.svg`.

| Platform | How to use Draw.io |
|-|-|
| macOS + Windows (any browser) | **Web app (recommended):** [app.diagrams.net](https://app.diagrams.net) — no install. Open/save `.drawio` files locally. |
| macOS | Desktop app: `brew install --cask drawio` |
| Windows | Desktop app: download the `.exe` installer from [github.com/jgraph/drawio-desktop/releases](https://github.com/jgraph/drawio-desktop/releases) |

**Exporting plain SVG (important for commit-friendly diffs):**
1. File → Export As → SVG
2. In the SVG export dialog, **uncheck** "Embed Images" and **uncheck** "Include a copy of my diagram" (reduces file size, keeps diff clean).
3. Save next to your `.drawio` source file with the same basename.

Any equivalent diagramming tool that exports standard SVG (Lucidchart, Excalidraw, etc.) also satisfies the ticket requirement.

### 9. `sigma-cli` backends (**FB-W08-20**, and **FB-W04-10**)

`sigma-cli` ≥ 0.9 ships with **no backends bundled** — converting to Splunk SPL requires a separate plugin install:

```bash
# Option A — sigma plugin manager (recommended, works in sigma-cli ≥ 0.9):
sigma plugin install splunk

# Option B — pip:
pip install pySigma-backend-splunk
```

Then test:

```bash
sigma convert -t splunk sigma-rules/xss-search-payload.yml
# → SPL query string output (no error)
```

| Platform | Notes |
|----------|-------|
| macOS | Same pip/sigma commands in bash or zsh |
| Windows | Run in Git Bash, WSL, or CMD (`py -m pip install pySigma-backend-splunk`) |

If you see `Backend 'splunk' not found` — run the plugin install above (it is a missing package, not a YAML logsource error).

### 10. Screen recording — OBS / QuickTime (**FB-W08-21**)

**FB-W08-21** requires a **~5 min `tabletop-walkthrough.mp4`** (or a working hosted URL in notes).

| Platform | Tool | How to get it |
|----------|------|--------------|
| macOS | **QuickTime Player** (built-in) | File → New Screen Recording; export as `.mov`/`.mp4` |
| macOS | **OBS Studio** | `brew install --cask obs` |
| Windows | **Xbox Game Bar** (built-in, Win 10/11) | `Win + G` → Capture → Record (`Win + Alt + R` to start/stop); saves to `%USERPROFILE%\Videos\Captures\` |
| Windows | **OBS Studio** | `winget install OBSProject.OBSStudio` or download from [obsproject.com](https://obsproject.com) |

**If the video is too large for git:** paste a working URL (Google Drive, Loom, WeTransfer, etc.) in your `engagement-notes.md` under the `tabletop-scenario` heading — that satisfies the acceptance criterion.

### 11. `osv-scanner` + `trufflehog` (**FB-W09-22**)

**`osv-scanner`** — reads lockfiles and queries the [OSV database](https://osv.dev) for known CVEs.

```bash
# Install:
# macOS
brew install osv-scanner

# Windows — download the release binary from:
# https://github.com/google/osv-scanner/releases
# Place it on your PATH (e.g. C:\tools\osv-scanner.exe), then:
osv-scanner.exe -r . --format json > submissions/FB-W09-22/scanner-out/osv.json

# macOS / Linux:
osv-scanner -r . --format json > submissions/FB-W09-22/scanner-out/osv.json
```

| Platform | Notes |
|----------|-------|
| macOS | `brew install osv-scanner` (Homebrew Formulae) |
| Windows | Release binary from GitHub releases page — no `winget` entry as of 2026; Scoop (`scoop install osv-scanner`) may also work |

---

**`trufflehog`** — scans the filesystem for secrets and optionally verifies them against live APIs.

```bash
# Install:
# macOS
brew install trufflesecurity/trufflehog/trufflehog

# Windows — download the release binary from:
# https://github.com/trufflesecurity/trufflehog/releases
# Place it on your PATH, or run via WSL:
trufflehog filesystem <repo-path> --only-verified --json \
  > submissions/FB-W09-22/scanner-out/trufflehog.json
```

| Platform | Notes |
|----------|-------|
| macOS | `brew install trufflesecurity/trufflehog/trufflehog` |
| Windows | Release binary from GitHub releases (`.exe`), or run in Git Bash / WSL2 for full parity |

**Expected outcome on the training source:** With `--only-verified`, TruffleHog attempts to call the respective APIs to confirm secrets are live. The training source uses SEEDED placeholder values — they will not verify. **Zero verified findings is the correct outcome for a sanitized codebase.** Document your command, the output (empty or minimal), and explain in `trufflehog-scan-output` that training SEEDED values do not verify against live APIs — this demonstrates the tool working correctly.

The AKIA-pattern values from FB-W02-05 (e.g. `AKIAXHJYYX32SEEDED01`) are present in `.env.production` and `.env.local`. TruffleHog detects the pattern, calls AWS STS to verify → fails → not reported as a verified finding. If you want to see the raw detector output (without live verification), run without `--only-verified` for a comparison run.

---

### 12. `terraform`, `tfsec`, `checkov` (**FB-W09-23**)

**`terraform`** — Terraform CLI for plan/apply and drift detection.

```bash
# macOS
brew install hashicorp/tap/terraform

# Windows
winget install Hashicorp.Terraform
# or: choco install terraform / scoop install terraform
```

| Platform | Notes |
|----------|-------|
| macOS | `brew install hashicorp/tap/terraform` |
| Windows | `winget install Hashicorp.Terraform` or the official `.exe` installer from [developer.hashicorp.com/terraform/downloads](https://developer.hashicorp.com/terraform/downloads) |

---

**`tfsec`** — fast static analysis of Terraform files; good for PR gates.

```bash
# macOS
brew install tfsec

# Windows
winget install aquasecurity.tfsec
# or: scoop install tfsec / release binary from https://github.com/aquasecurity/tfsec/releases
```

| Platform | Notes |
|----------|-------|
| macOS | `brew install tfsec` |
| Windows | `winget install aquasecurity.tfsec` or release binary from GitHub |

Usage:
```bash
cd infra/
tfsec . --format json --out ../submissions/FB-W09-23/iac-out/tfsec.json
```

---

**`checkov`** — broader IaC scanner (Terraform, K8s, Helm, CloudFormation).

```bash
pip install checkov
# Windows: py -m pip install checkov
```

| Platform | Notes |
|----------|-------|
| macOS | `pip3 install checkov` (uses same Python as other pip tools — §1) |
| Windows | `py -m pip install checkov` (Git Bash / CMD) |

Usage:
```bash
checkov -d infra/ --framework terraform \
  --output json \
  --output-file-path submissions/FB-W09-23/iac-out/checkov.json
```

**Checkov vs tfsec overlap:** Both tools check similar rules; deduplication in `exec-summary` is expected and explicitly mentioned in the ticket FAQ.

**Prowler in FB-W09-23:** The ticket also references `prowler` for drift detection — already covered in §1 (Python tools row) and FB-W06-16.

---

### 13. `pandoc` — Markdown to PDF / HTML export (**FB-W12-29**)

**`pandoc`** — Universal document converter. Used in **FB-W12-29** to render `report.md` into `report.html` or `report.pdf` for the capstone red-team report submission.

**Install:**

```bash
# macOS
brew install pandoc

# Windows (PowerShell / CMD)
winget install JohnMacFarlane.Pandoc
# or: choco install pandoc   (if Chocolatey is installed)
# or: download the .msi installer from https://pandoc.org/installing.html
```

| Platform | Command |
|----------|---------|
| macOS | `brew install pandoc` |
| Windows | `winget install JohnMacFarlane.Pandoc` (or official `.msi` from [pandoc.org](https://pandoc.org/installing.html)) |

**Usage (FB-W12-29 report rendering):**

```bash
# Export to PDF (requires a LaTeX distribution or weasyprint)
pandoc report.md -o report.pdf

# Export to HTML (no LaTeX required — recommended if LaTeX is not installed)
pandoc report.md -o report.html

# Export to HTML with a basic CSS for readability (optional)
pandoc report.md --standalone -o report.html
```

**PDF alternative — VS Code Markdown PDF extension:**

If pandoc PDF fails (missing LaTeX), use the VS Code **Markdown PDF** extension:

1. Install via VS Code Extensions panel: search `Markdown PDF` (publisher: yzane).
2. Open `report.md` → right-click → **Markdown PDF: Export (pdf)**.
3. Saves `report.pdf` in the same folder — move to `submissions/FB-W12-29/`.

Works cross-platform (macOS + Windows) — no LaTeX required.

**HTML alternative — browser print-to-PDF:**

```bash
# Generate HTML first, then open in browser and File → Print → Save as PDF
pandoc report.md -o report.html
open report.html          # macOS
start report.html         # Windows (CMD)
```

| Platform | Recommended path |
|----------|-----------------|
| macOS | `brew install pandoc` → `pandoc report.md -o report.html` |
| Windows | `winget install JohnMacFarlane.Pandoc` → same command in PowerShell/CMD |
| Both (no LaTeX) | VS Code Markdown PDF extension **or** `pandoc report.md -o report.html` then print-to-PDF |

---

**Rule of thumb:** If a command fails on your OS, translate **paths and shell**, keep **the same logical step** (same URL, same AWS profile, same evidence). Document what you ran in `engagement-notes.md`.

## Deliverables layout

Each ticket expects artifacts under:

`submissions/FB-Wxx-yy/`

(e.g. `submissions/FB-W01-01/engagement-notes.md`). Paths in individual tickets on the **Internship Portal** are authoritative. Create folders under **`submissions/`** at this **repository root** (same folder as `docker-compose.yml`).

## Ops checklist

1. Verify repo layout matches [Repository access](#repository-access-reference).
2. Start Docker — [Docker stack](#docker-stack-recommended).
3. Skim [macOS and Windows](#macos-and-windows) before **FB-W01-01** (and when tickets use Unix-only examples).
4. Complete **FB-W01-01** on the **Internship Portal**.