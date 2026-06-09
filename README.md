# Linux CLI Bootcamp (WSL Edition)

A practical, self-paced bootcamp to help teammates learn Linux CLI by doing.

## Audience

- Beginners who use Windows and can run WSL (Ubuntu).
- Teammates who want command-line confidence for daily engineering tasks.

## Learning Pattern

Each module follows the same flow:
1. Learn a small concept.
2. See a tiny command example.
3. Solve practical exercises.
4. Run a self-check script.

## Prerequisites

- Windows 10/11
- WSL with Ubuntu
- Basic ability to open a terminal

If WSL is not ready, start at `SETUP_WSL.md`.

## Quick Start

1. Open Ubuntu (WSL terminal).
2. Clone this repo and `cd` into it.
3. Initialize practice data:

```bash
bash scripts/reset-sandbox.sh
```

4. Launch the interactive bootcamp menu:

```bash
bash scripts/bootcamp.sh
```

From the menu, choose a module, open its lesson file, and run checks when available.

### Manual Mode (Optional)

If you prefer direct commands, use this flow:

1. Start with Module 00:

```bash
cd modules/00-orientation
```

2. Read and practice:
   - `lesson.md`
   - `exercises.md`
3. Run validation:

```bash
bash check.sh
```

## Curriculum Path

See `curriculum/index.md` for module order and estimated time.

## Helpful Commands

- Reset practice files: `bash scripts/reset-sandbox.sh`
- Check progress: `bash scripts/progress.sh`
- Smoke test all checks: `bash scripts/smoke-checks.sh`

## Suggested Schedule

- Day 1: Modules 00-01
- Day 2: Modules 02-03
- Day 3: Module 04 + Mini Project

## Notes

- Run commands from Ubuntu terminal (WSL), not PowerShell.
- It is normal to make mistakes. Use hints from check scripts and retry.
