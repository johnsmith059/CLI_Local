# Module 01 - Files and Directories

## What You Will Learn

- Create and organize folders/files.
- Copy, move, rename, and delete safely.
- Use wildcard patterns for faster operations.
- Understand when to use `rm -r`.

## Core Commands

### Create

```bash
mkdir demo
mkdir -p demo/a/b
touch demo/note.txt
```

### Copy and Move

```bash
cp demo/note.txt demo/note-copy.txt
mv demo/note-copy.txt demo/archive.txt
```

### Remove

```bash
rm demo/archive.txt
rm -r demo/a
```

### Wildcards (Globbing)

```bash
ls sandbox/projects/*.txt
cp sandbox/projects/*.md sandbox/backup/
```

## Common Mistakes and Recovery

- Deleted wrong file: pause and check command before pressing Enter next time.
- `rm` fails on directory: use `rm -r <dir>`.
- Wildcard copied too much: inspect with `ls pattern` first, then run action.
