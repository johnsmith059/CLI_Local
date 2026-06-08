# Module 04 - Permissions and Processes

## What You Will Learn

- Read Linux permission bits.
- Change file permission safely.
- Inspect running processes.
- Stop an unneeded process.

## Core Commands

### Permissions

```bash
ls -l sandbox/scripts
chmod u+x sandbox/scripts/deploy.sh
```

### Ownership (Awareness)

```bash
ls -l sandbox/scripts/deploy.sh
# sudo chown <user>:<group> sandbox/scripts/deploy.sh
```

### Process Inspection

```bash
ps aux | grep bash
top
```

### Process Control

```bash
sleep 300 &
jobs
kill %1
```

## Mini Practice

1. Make `sandbox/scripts/deploy.sh` executable by owner.
2. Start a background `sleep` command.
3. Confirm it appears in `jobs`.
4. Stop it using `kill`.
