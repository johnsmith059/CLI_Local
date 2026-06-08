# Module 03 - Pipes and Redirection

## What You Will Learn

- Combine commands using pipes.
- Save command output to files.
- Append output without overwriting.
- Separate standard output and error output.

## Core Commands

### Pipe Output

```bash
cat sandbox/logs/app.log | grep "ERROR"
```

### Redirect Output

```bash
grep "ERROR" sandbox/logs/app.log > sandbox/results/errors-only.log
```

### Append Output

```bash
grep "WARN" sandbox/logs/app.log >> sandbox/results/errors-only.log
```

### Redirect Errors

```bash
ls sandbox/not-found 2> sandbox/results/errors-command.log
```

## Mini Practice

1. Save all `INFO` lines from `app.log` into `sandbox/results/info.log`.
2. Append all `WARN` lines to the same file.
3. Trigger one command error and redirect it to `sandbox/results/cmd.err`.
