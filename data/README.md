# Instance data bundle

This folder holds a **full logical backup** of the Paperclip PostgreSQL database from the machine that produced this repo, plus metadata.

## Contents

| Path | Description |
|------|-------------|
| `instance-backup/paperclip-20260331-230731.sql` | Plain SQL backup (`pnpm paperclipai db:backup`). Captures companies, agents, issues, runs, auth-related rows, etc., as of **2026-03-31** (UTC in file header). |

**Paperclip version used when the backup was taken:** `@paperclipai/server` **0.3.1** (match your Paperclip checkout or release when restoring).

**Object storage:** No `data/storage` snapshot was included (uploads folder was empty on source). If you use issue attachments later, copy `~/.paperclip/instances/default/data/storage` separately if needed.

## Security

- Treat this SQL file as **confidential**. It can include account/session-related columns and your full company state.
- Prefer a **private** GitHub repo, or omit `data/instance-backup` from public forks.
- After any restore on a shared machine, **rotate** API keys, OAuth tokens, and JWT-related secrets.

## Restore (operator-level)

Restoring is **not** the same as `company import`: it replaces or seeds the **entire** app database. Only do this if you need full fidelity (run history, IDs, auth state) and you know how your Postgres is hosted (embedded vs `DATABASE_URL`).

Typical steps (high level):

1. Use the **same major Paperclip version** as the backup era.
2. Stop the Paperclip server.
3. Point `DATABASE_URL` at an empty database, or reset the target DB per your ops playbook.
4. Apply the SQL with `psql` (or your admin tool), e.g. `psql "$DATABASE_URL" -f instance-backup/paperclip-20260331-230731.sql`.
5. Start Paperclip and verify `/api/health`. Reconfigure `.env` and rotate secrets.

If you only need the team/tasks/skills content, prefer **`pnpm paperclipai company import`** from the repo root (see main [README.md](../README.md)) instead of restoring raw SQL.
