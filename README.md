# prompt-clarifier

**A skill for Hermes Agent and Claude Code that checks a draft prompt before the agent runs it.**
It tests the prompt against 4 criteria (unambiguity, completeness, input data, expected result), asks clarifying questions as native `clarify` cards, assembles the refined prompt with explicit assumptions, and — after an explicit confirmation — runs the task and hands the result to an independent acceptance pass.

[English](README.md) · [Русский](docs/ru/README.md) · [Deutsch](docs/de/README.md) · [Français](docs/fr/README.md) · [Español](docs/es/README.md) · [Italiano](docs/it/README.md)

## What it does

1. **Checks** the draft prompt against 4 criteria and separates what is stated, what is derivable from files, and what is a real gap.
2. **Asks** only the gaps: one `clarify` card carries 1–5 questions, up to 10 per run; every question has a full sentence, a "why I ask" line, an "if otherwise" line and up to 4 options with the recommended one first. A skipped question falls back to the recommended option and is listed as taken by default.
3. **Assembles** the refined prompt with an "Assumptions" block, a "Values" list where every number has a source, and the defaults taken on timeout.
4. **Confirms** with one `clarify` card ("Run it?" — only an explicit "Yes, run it" starts the task).
5. **Runs** the task and delivers the result to a separate acceptance agent (up to 3 rework rounds).

## Requirements

- Hermes Agent or Claude Code;
- separate agents for the analysis, re-check and acceptance passes (Hermes `delegate_task`, Claude Code subagents) — without them the skill still works and states "analysis not delegated" in the output;
- Python 3.8+ — optional, only for the date helper `scripts/calendar.py`.

## Install

From the command line (bash — macOS, Linux, WSL, Git Bash):

```bash
bash install/install.sh --data "$HOME/prompt-clarifier-data"
```

PowerShell (Windows):

```powershell
.\install\install.ps1 -Data "$HOME\prompt-clarifier-data"
```

Or ask your agent: "Install the prompt-clarifier skill from this repository following docs/AGENT-INSTALL.md."

Details, flags, manual installation, update and removal: [docs/INSTALL.md](docs/INSTALL.md).

## Documentation

| Document | What it covers |
|---|---|
| [docs/INSTALL.md](docs/INSTALL.md) | install, flags, data folder, update, removal |
| [docs/USAGE.md](docs/USAGE.md) | how to invoke it and what you get |
| [docs/HOW-IT-WORKS.md](docs/HOW-IT-WORKS.md) | the 9 stages, separate agents, rules, acceptance, journal |
| [docs/AGENT-INSTALL.md](docs/AGENT-INSTALL.md) | a short route for an agent installing the skill from a prompt |

Translations: [Русский](docs/ru/README.md) · [Deutsch](docs/de/README.md) · [Français](docs/fr/README.md) · [Español](docs/es/README.md) · [Italiano](docs/it/README.md)

## Repository layout

```text
prompt-clarifier/   the skill: SKILL.md, references/, templates/, scripts/
install/            install.sh and install.ps1
docs/               documentation (English source plus ru, de, fr, es, it)
```

## License

[Apache License 2.0](LICENSE) — see also [NOTICE](NOTICE) and [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
