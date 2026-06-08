# Module 05 - Mini Project: Incident Triage

## Scenario

You are the on-call engineer. A service had intermittent failures last night.

Use CLI commands to investigate logs and produce a short findings note.

## Inputs

- `sandbox/logs/app.log`
- `sandbox/logs/auth.log`
- `sandbox/data/users.txt`

## Tasks

1. Identify all `ERROR` events and count them.
2. Identify top repeated warning patterns.
3. Search auth log for failed login attempts.
4. Create `sandbox/results/incident-summary.txt` with:
   - Total ERROR lines
   - Suspected timeframe
   - 2-3 likely causes based on logs
   - Suggested immediate action

## Suggested Commands

- `grep`, `wc -l`, `sort`, `uniq -c`, `head`, `tail`, `cut`, `awk` (optional)

## Done Criteria

- `incident-summary.txt` exists and is readable.
- Findings are evidence-based (copied from actual log lines).
