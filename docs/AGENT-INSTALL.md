# Installing prompt-clarifier from an agent prompt

This page is written for an AI agent that the person asked to install the prompt-clarifier skill. Follow the steps below and report what you did.

## The person's request

The person says something like:

> Install the prompt-clarifier skill from <repository or folder path> for Hermes Agent (or Claude Code). Use the data folder <path>.

If the person did not name the data folder, ask for it or choose `<home>/prompt-clarifier-data` and say so.

## Steps

1. Find the skill files: the repository (or a local clone) contains `prompt-clarifier/SKILL.md` and `install/install.sh` (or `install/install.ps1`).
2. Create the data folder if it does not exist: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
3. Run the installer with the data folder:

```bash
bash install/install.sh --data "/path/to/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Data "C:\path\to\prompt-clarifier-data"
```

Add `--claude` / `-Claude` to install for Claude Code; add `--to <dir>` / `-To <dir>` for a custom skills root.

4. If you cannot run the installer, copy `prompt-clarifier/` into `<HERMES_HOME>/skills/productivity/` (or `~/.claude/skills/`) and replace `[data folder]` in the installed `SKILL.md` with the data folder path.
5. Verify: run `hermes skills list --source local` (the line `prompt-clarifier | productivity | local | enabled` must be present) or check that the installed `SKILL.md` has no `[data folder]` left.
6. Report: where the skill was installed, which data folder was set, the verification output, and that a new chat is needed for the skill to show up.
