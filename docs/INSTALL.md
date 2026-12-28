# Installation

prompt-clarifier is a folder of text files plus one optional Python script. The installer copies it into the skills folder of Hermes Agent or Claude Code and fills in the data folder path in `SKILL.md`.

## What the installer does

1. Copies `prompt-clarifier/` into the target skills folder.
2. Moves an earlier copy of the skill aside to `skill-backups/prompt-clarifier.bak-<timestamp>` next to the skills folder (outside the skills tree Hermes scans).
3. Replaces the `[data folder]` placeholder in the installed `SKILL.md` with the path passed via `--data` / `-Data`.
4. Creates the data folder layout if it is missing: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
5. Prints the `hermes skills list` line when `hermes` is on PATH.

## Requirements

- Hermes Agent or Claude Code.
- bash (macOS, Linux, WSL, Git Bash on Windows) or PowerShell 5+ (Windows).
- Python is not required: the installer uses Python only if it is present, otherwise `sed`.

## Install with the installer (Hermes)

bash:

```bash
git clone <repository-url> prompt-clarifier-src
cd prompt-clarifier-src
bash install/install.sh --data "/path/to/prompt-clarifier-data"
```

PowerShell:

```powershell
git clone <repository-url> prompt-clarifier-src
cd prompt-clarifier-src
.\install\install.ps1 -Data "C:\path\to\prompt-clarifier-data"
```

Where it goes: `$HERMES_HOME/skills/productivity/prompt-clarifier`. When `HERMES_HOME` is not set: `~/.hermes` on macOS and Linux, `%LOCALAPPDATA%\hermes` on Windows.

## Install for Claude Code

bash:

```bash
bash install/install.sh --claude --data "$HOME/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Claude -Data "$HOME\prompt-clarifier-data"
```

The target is `~/.claude/skills/prompt-clarifier`.

## Installer options

| Flag (bash) | Flag (PowerShell) | Meaning |
|---|---|---|
| `--data <dir>` | `-Data <dir>` | the data folder; replaces `[data folder]` in `SKILL.md` |
| `--claude` | `-Claude` | install for Claude Code (`~/.claude/skills`) |
| `--hermes` | — | install for Hermes (default) |
| `--to <dir>` | `-To <dir>` | install into a custom skills root |
| `-h`, `--help` | — | show help |

## Without the installer

Copy the folder and replace the placeholder by hand:

```bash
mkdir -p "$HERMES_HOME/skills/productivity"
cp -r prompt-clarifier "$HERMES_HOME/skills/productivity/"
sed -i 's|\[data folder\]|/path/to/prompt-clarifier-data|g' \
  "$HERMES_HOME/skills/productivity/prompt-clarifier/SKILL.md"
```

Windows (PowerShell):

```powershell
Copy-Item -Recurse prompt-clarifier "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier"
(Get-Content "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier\SKILL.md" -Raw) `
  -replace '\[data folder\]', 'C:\path\to\prompt-clarifier-data' |
  Set-Content "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier\SKILL.md" -Encoding UTF8 -NoNewline
```

## The data folder

The data folder is where the skill keeps its working files. Create it once:

```bash
mkdir -p "/path/to/prompt-clarifier-data/sources/inputs" \
         "/path/to/prompt-clarifier-data/artifacts" \
         "/path/to/prompt-clarifier-data/runs"
touch "/path/to/prompt-clarifier-data/runs/journal.md"
```

- `sources/inputs/` — draft prompts and input files;
- `artifacts/<YYYY-MM-DD>-<topic>/` — run results and `prompt.md` handover files;
- `runs/journal.md` — the append-only run journal.

## Install from an agent prompt

Ask your agent to install the skill. The short instruction for the agent is [AGENT-INSTALL.md](AGENT-INSTALL.md).

## Verify

```bash
hermes skills list --source local
```

The list should show `prompt-clarifier | productivity | local | enabled`. Then open a new chat and say "clarify this prompt: ..." or «уточни задачу: ...».

## Update

Run the installer again after pulling the new version: the previous copy is kept in `skill-backups/prompt-clarifier.bak-<timestamp>` next to the skills folder. The data folder is not touched.

## Uninstall

```bash
rm -rf "$HERMES_HOME/skills/productivity/prompt-clarifier"
```

The data folder stays.

## Troubleshooting

- **The skill is not listed.** Restart Hermes Desktop (or run `/exit` and start `hermes` again) so the skill shows up in new chats.
- **SKILL.md still contains `[data folder]`.** The installer ran without `--data` / `-Data`; rerun it with the flag or replace the placeholder by hand.
- **`hermes skills list` truncates long names.** Compare by prefix.
