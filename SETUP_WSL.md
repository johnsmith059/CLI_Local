# WSL + Ubuntu Setup

This bootcamp is designed for WSL Ubuntu.

## 1) Install WSL and Ubuntu

In PowerShell (Run as Administrator):

```powershell
wsl --install -d Ubuntu
```

Restart if prompted.

## 2) Open Ubuntu Terminal

- Start Menu -> Ubuntu
- Complete initial Linux username/password creation.

## 3) Update Package Lists

In Ubuntu:

```bash
sudo apt update
sudo apt upgrade -y
```

## 4) Verify Core Tools

```bash
bash --version
grep --version
ls --version
```

## 5) Clone the Bootcamp Repo

```bash
git clone <your-internal-repo-url>
cd <repo-folder>
```

## 6) Initialize Sandbox

```bash
bash scripts/reset-sandbox.sh
```

## 7) Launch the Bootcamp Menu

```bash
bash scripts/bootcamp.sh
```

Use this menu as the main navigation entrypoint for modules, checks, and progress.

## Common Issues

### Command works in Ubuntu but not in PowerShell

Use Ubuntu terminal for all exercises.

### Permission denied while running script

Run with `bash script-name.sh`, for example:

```bash
bash scripts/progress.sh
```

### Path confusion (`C:\\` vs `/home/...`)

In WSL, prefer Linux paths like `/home/<user>/...`.

### Broken files due to line endings

If needed:

```bash
sudo apt install -y dos2unix
dos2unix scripts/*.sh modules/*/check.sh
```
