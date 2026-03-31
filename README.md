# Codemurf-agents

Portable [Agent Company](https://agentcompanies.io) package (exported from [Paperclip](https://paperclip.ing)) for the Codemurf Agents team: CEO, CMO, CTO, UX Designer, onboarding project, tasks, and skills.

This repo includes **both**:

- **Current company package** — markdown + `.paperclip.yaml` at the repo root (agents, projects, tasks, skills).
- **Full database snapshot** — see [`data/`](data/) for a PostgreSQL SQL backup of the source Paperclip instance (optional restore; advanced).

![Org Chart](images/org-chart.png)

## Repository layout

| Location | Purpose |
|----------|---------|
| Repo root (`COMPANY.md`, `agents/`, `tasks/`, …) | Portable company import (`paperclipai company import`). |
| [`data/instance-backup/`](data/instance-backup/) | Full `db:backup` SQL from the source machine. |
| [`data/README.md`](data/README.md) | Restore notes, security warnings, Paperclip version. |
| `setup.ps1` / `setup.sh` | Print import commands for Paperclip. |

## What's inside

| Content | Count |
|---------|-------|
| Agents | 4 |
| Projects | 1 |
| Skills | 4 |
| Tasks | 6 |

### Agents

| Agent | Role | Reports To |
|-------|------|------------|
| CEO | CEO | — |
| CMO | CMO | ceo |
| CTO | CTO | ceo |
| UX Designer | designer | ceo |

### Projects

- **Onboarding**

### Skills

| Skill | Description | Source |
|-------|-------------|--------|
| paperclip-create-agent | | [paperclip](https://github.com/paperclipai/paperclip) |
| paperclip-create-plugin | | [paperclip](https://github.com/paperclipai/paperclip) |
| paperclip | | [paperclip](https://github.com/paperclipai/paperclip) |
| para-memory-files | | [paperclip](https://github.com/paperclipai/paperclip) |

## Setup

1. Clone [Paperclip](https://github.com/paperclipai/paperclip), install dependencies, and start the dev server (`pnpm dev`). Or use your own Paperclip deployment.
2. Clone this repo (or copy this folder).
3. Import this package into Paperclip (from the **Paperclip** repo root, with the API reachable):

**Windows (PowerShell)** — run `.\setup.ps1` from this folder and follow the printed command.

**macOS / Linux** — run `chmod +x setup.sh && ./setup.sh` and follow the printed command.

**Manual import** (path must be the folder that contains `COMPANY.md`):

```bash
pnpm paperclipai company import /path/to/Codemurf-agents --target new --new-company-name "Codemurf Agents" --yes
```

Preview without applying:

```bash
pnpm paperclipai company import /path/to/Codemurf-agents --target new --dry-run
```

4. Configure environment for your instance: `ANTHROPIC_API_KEY` (or Claude Code login), `PAPERCLIP_API_KEY` / agent JWT as required by your adapters. Do not commit `.env` files.

See [Paperclip importing & exporting](https://github.com/paperclipai/paperclip/blob/master/docs/guides/board-operator/importing-and-exporting.md) for details.

### Full instance data (SQL)

For a **complete copy** of the Paperclip database (not usually needed for a new machine), read [`data/README.md`](data/README.md) and use the file under `data/instance-backup/`. Prefer **company import** from the repo root unless you explicitly need run history and DB-level state.

---

Company package and SQL backup refreshed **2026-03-31** (Paperclip `@paperclipai/server` **0.3.1**).
