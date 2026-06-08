# Module 02 - View and Search Text

## What You Will Learn

- Inspect files quickly.
- Read large files safely.
- Count, sort, and deduplicate lines.
- Search for patterns with `grep`.

## Core Commands

### View File Content

```bash
cat sandbox/logs/app.log
less sandbox/logs/app.log
head -n 5 sandbox/logs/app.log
tail -n 5 sandbox/logs/app.log
```

### Count and Summarize

```bash
wc -l sandbox/logs/app.log
```

### Sort and Uniq

```bash
sort sandbox/data/users.txt
sort sandbox/data/users.txt | uniq
```

### Search with `grep`

```bash
grep "ERROR" sandbox/logs/app.log
grep -n "login" sandbox/logs/app.log
```

## Common Mistakes and Recovery

- `cat` floods screen on huge file: use `less`.
- Search returns nothing: check case and spelling; try `grep -i`.
- Wrong file path: run `ls` first to confirm location.
