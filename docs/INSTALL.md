# Installation

Zecaro prompt clarifier is a folder of text files plus one optional Python script. The installer copies it into the skills folder of Hermes Agent, Claude Code or another Agent Skills harness (Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI, Antigravity, Kilo Code) and fills in the data folder path in `SKILL.md`.

## What the installer does

1. Copies `prompt-clarifier/` into the target skills folder.
2. Moves an earlier copy of the skill aside to `skill-backups/prompt-clarifier.bak-<timestamp>` next to the skills folder (outside the skills tree the harness scans).
3. Replaces the `[data folder]` placeholder in the installed `SKILL.md` with the path passed via `--data` / `-Data`.
4. Creates the data folder layout if it is missing: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
5. Prints the `hermes skills list` line when installing for Hermes and `hermes` is on PATH.

## Requirements

- Hermes Agent, Claude Code, or another harness from the ports table in [prompt-clarifier/references/harnesses.md](../prompt-clarifier/references/harnesses.md).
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

Other targets: `--claude` (Claude Code), `--agents` (the universal `~/.agents/skills` root read by Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw with its default state dir, Gemini CLI, Copilot CLI, Antigravity and Kilo Code), `--codex`, `--dsh`, `--zcode`, `--opencode`, `--openclaw`, `--cursor`, `--copilot`, `--gemini`, `--antigravity` - see the flag table below.

## Install for Claude Code and other harnesses

bash:

```bash
bash install/install.sh --claude --data "$HOME/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Claude -Data "$HOME\prompt-clarifier-data"
```

The target is `~/.claude/skills/prompt-clarifier`.

Other harnesses: `bash install/install.sh --agents --data "$HOME/prompt-clarifier-data"` installs into the universal `~/.agents/skills/prompt-clarifier`; use `--dsh`, `--zcode`, `--opencode`, `--openclaw`, `--cursor`, `--copilot`, `--gemini` or `--antigravity` for the harness-native folders. PowerShell accepts `-Agents`, `-Codex`, `-Dsh`, `-Zcode`, `-Opencode`, `-Openclaw`, `-Cursor`, `-Copilot`, `-Gemini`, `-Antigravity`; `-Hermes` and `-Claude` exist too.

## Installer options

| Flag (bash) | Flag (PowerShell) | Meaning |
|---|---|---|
| `--data <dir>` | `-Data <dir>` | the data folder; replaces `[data folder]` in `SKILL.md` |
| `--hermes` | `-Hermes` | install for Hermes (default): `<HERMES_HOME>/skills/productivity` |
| `--claude` | `-Claude` | install for Claude Code: `~/.claude/skills` |
| `--agents` | `-Agents` | universal root `~/.agents/skills` (Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw with its default state dir, Gemini CLI, Copilot CLI, Antigravity, Kilo Code) |
| `--codex` | `-Codex` | same universal root for Codex CLI (`$CODEX_HOME/skills` is deprecated) |
| `--dsh` | `-Dsh` | DeepSeek Harness: `~/.dsh/skills` |
| `--zcode` | `-Zcode` | ZCode: `~/.zcode/skills` |
| `--opencode` | `-Opencode` | OpenCode: `~/.config/opencode/skills` |
| `--openclaw` | `-Openclaw` | OpenClaw: `$OPENCLAW_STATE_DIR/skills` or `~/.openclaw/skills` |
| `--cursor` | `-Cursor` | Cursor: `~/.cursor/skills` |
| `--copilot` | `-Copilot` | Copilot CLI: `~/.copilot/skills` |
| `--gemini` | `-Gemini` | Gemini CLI: `~/.gemini/skills` |
| `--antigravity` | `-Antigravity` | Antigravity: `~/.gemini/config/skills` |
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

For Hermes the list should show `prompt-clarifier | productivity | local | enabled`. For every harness the installed `SKILL.md` must have no `[data folder]` left; start a new chat or session and invoke the skill (`/prompt-clarifier` in Hermes, Claude Code, Copilot CLI and Antigravity; `/prompt-clarifier` or `/skill prompt-clarifier` in OpenClaw; `$prompt-clarifier` or `/skills` in Codex CLI; the `/` menu in ZCode and OpenCode) or say "clarify this prompt: ..." or «уточни задачу: ...».

## Update

Run the installer again after pulling the new version: the previous copy is kept in `skill-backups/prompt-clarifier.bak-<timestamp>` next to the skills folder. The data folder is not touched.

## Uninstall

```bash
rm -rf "$HERMES_HOME/skills/productivity/prompt-clarifier"
```

The data folder stays.

## Troubleshooting

- **The skill is not listed.** Restart Hermes Desktop (or run `/exit` and start `hermes` again), or start a new session in your harness, so the skill shows up in new chats.
- **SKILL.md still contains `[data folder]`.** The installer ran without `--data` / `-Data`; rerun it with the flag or replace the placeholder by hand.
- **`hermes skills list` truncates long names.** Compare by prefix.
