# Installing Zecaro Prompt Clarifier from an agent prompt

This page is written for an AI agent that the person asked to install the Zecaro prompt clarifier skill. Follow the steps below and report what you did.

## The person's request

The person says something like:

> Install the Zecaro prompt clarifier skill from <repository or folder path> for <harness: Hermes Agent / Claude Code / Codex CLI / DeepSeek Harness / ZCode / OpenCode / ...>. Use the data folder <path>.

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

Add the target flag of the harness: `--claude` / `-Claude` (Claude Code), `--agents` / `-Agents` (the universal `~/.agents/skills` root read by Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw with its default state dir, Gemini CLI, Copilot CLI, Antigravity and Kilo Code), `--codex` / `-Codex`, `--dsh` / `-Dsh`, `--zcode` / `-Zcode`, `--opencode` / `-Opencode`, `--openclaw` / `-Openclaw`, `--cursor` / `-Cursor`, `--copilot` / `-Copilot`, `--gemini` / `-Gemini`, `--antigravity` / `-Antigravity`; `--hermes` / `-Hermes` is the default. Add `--to <dir>` / `-To <dir>` for a custom skills root.

4. If you cannot run the installer, copy `prompt-clarifier/` into the harness skills root (`<HERMES_HOME>/skills/productivity/`, `~/.claude/skills/`, `~/.agents/skills/`, or the folder from the target table in [prompt-clarifier/references/harnesses.md](../prompt-clarifier/references/harnesses.md)) and replace `[data folder]` in the installed `SKILL.md` with the data folder path.
5. Verify: for Hermes run `hermes skills list --source local` (the line `prompt-clarifier | productivity | local | enabled` must be present); for every harness check that the installed `SKILL.md` has no `[data folder]` left and that the skill appears in the harness (Claude Code `/prompt-clarifier`; Codex `/skills`; ZCode and OpenCode `/` menu; OpenClaw `/prompt-clarifier` or `/skill prompt-clarifier`).
6. Report: where the skill was installed, which data folder was set, the verification output, and that a new chat or session is needed for the skill to show up.
