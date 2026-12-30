# Zecaro Prompt Clarifier

**Zecaro prompt clarifier ist ein Skill für Coding-Agenten — Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI, Antigravity und weitere Agent-Skills-Harnesses — der einen Prompt-Entwurf prüft, bevor der Agent ihn ausführt.**
Er prüft den Prompt anhand von 4 Kriterien (Eindeutigkeit, Vollständigkeit, Eingabedaten, erwartetes Ergebnis), stellt Rückfragen über das Ask-Tool des Harness (`clarify` in Hermes, `AskUserQuestion` in Claude Code und ZCode, `request_user_input` in Codex, `ask_user_question` in DeepSeek Harness, `question` in OpenCode, `ask_user` in OpenClaw, Copilot CLI und Gemini CLI, ein Textblock, wenn das Harness keines hat), stellt den verfeinerten Prompt mit expliziten Annahmen zusammen und führt die Aufgabe — nach einer ausdrücklichen Bestätigung — aus und übergibt das Ergebnis an eine unabhängige Abnahme.

[English](../../README.md) · [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Was es tut

1. **Prüft** den Prompt-Entwurf anhand von 4 Kriterien und trennt, was genannt ist, was sich aus Dateien ableiten lässt und was eine echte Lücke ist.
2. **Fragt** nur die Lücken ab: eine Ask-Tool-Karte trägt 1–5 Fragen (Grenzen je Harness: Hermes 5, Claude Code und ZCode 4, Codex und OpenClaw 3), bis zu 10 pro Durchlauf; jede Frage hat einen vollständigen Satz, eine Zeile "Why I ask" (warum ich frage), eine Zeile "If otherwise" (andernfalls) und bis zu 4 Optionen mit der empfohlenen zuerst. Eine übersprungene Frage fällt auf die empfohlene Option zurück und wird unter "Taken by default" aufgeführt.
3. **Stellt zusammen**: den verfeinerten Prompt mit einem Block "Assumptions" (Annahmen), einer Liste "Values" (Werte), in der jede Zahl eine Quelle hat, und den bei Zeitüberschreitung übernommenen Standardwerten.
4. **Bestätigt** mit einer Ask-Tool-Karte ("Run it?" — nur ein ausdrückliches "Yes, run it" startet die Aufgabe).
5. **Führt aus** und liefert das Ergebnis an einen separaten Abnahme-Agenten (bis zu 3 Nacharbeitsrunden).

## Voraussetzungen

- Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI, Antigravity oder ein anderes Harness, das `SKILL.md` aus `.agents/skills` liest (die Ports jedes Harness: [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md));
- separate Agenten für die Analyse-, die Nachprüfungs- und die Abnahmerunde (Hermes `delegate_task`; Codex `spawn_agent`; DeepSeek Harness `subagent`; OpenCode `subagent`; OpenClaw `sessions_spawn`; Claude-Code-, ZCode-, Cursor- und Copilot-CLI-Subagenten) — ohne sie funktioniert der Skill weiterhin und vermerkt "analysis not delegated" in der Ausgabe;
- Python 3.8+ — optional, nur für das Datums-Hilfsskript `scripts/calendar.py`.

## Installation

In der Kommandozeile (bash — macOS, Linux, WSL, Git Bash):

```bash
bash install/install.sh --data "$HOME/prompt-clarifier-data"
```

PowerShell (Windows):

```powershell
.\install\install.ps1 -Data "$HOME\prompt-clarifier-data"
```

Für andere Harnesses fügen Sie ein Zielflag hinzu: `--claude` (Claude Code), `--agents` (das universelle Root `~/.agents/skills`, das Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw mit seinem Standard-State-Ordner, Gemini CLI, Copilot CLI, Antigravity und Kilo Code lesen), `--codex`, `--dsh`, `--zcode`, `--opencode`, `--openclaw`, `--cursor`, `--copilot`, `--gemini`, `--antigravity`; PowerShell: `-Claude`, `-Agents`, `-Codex`, `-Dsh`, `-Zcode`, `-Opencode`, `-Openclaw`, `-Cursor`, `-Copilot`, `-Gemini`, `-Antigravity`. Die Flag-Tabelle steht in [docs/INSTALL.md](INSTALL.md).

Oder bitten Sie Ihren Agenten: "Install the Zecaro prompt clarifier skill from this repository following docs/AGENT-INSTALL.md."

Einzelheiten, Flags, manuelle Installation, Aktualisierung und Entfernung: [docs/INSTALL.md](INSTALL.md).

## Dokumentation

| Dokument | Inhalt |
|---|---|
| [docs/INSTALL.md](INSTALL.md) | Installation, Flags, Datenordner, Aktualisierung, Entfernung |
| [docs/USAGE.md](USAGE.md) | wie man ihn aufruft und was man bekommt |
| [docs/HOW-IT-WORKS.md](HOW-IT-WORKS.md) | die 9 Stufen, getrennte Agenten, Regeln, Abnahme, Journal |
| [docs/AGENT-INSTALL.md](AGENT-INSTALL.md) | ein kurzer Weg für einen Agenten, der den Skill anhand eines Prompts installiert |
| [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md) | Harness-Ports: Ask-Tools, Delegation, Ergebnisabbildung, Grenzen, Installationsordner |

Übersetzungen: [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Aufbau des Repositorys

```text
prompt-clarifier/   the skill: SKILL.md, references/, templates/, scripts/
install/            install.sh and install.ps1
docs/               documentation (English source plus ru, de, fr, es, it)
```

## Lizenz

[Apache License 2.0](../../LICENSE) — siehe auch [NOTICE](../../NOTICE) und [THIRD-PARTY-NOTICES.md](../../THIRD-PARTY-NOTICES.md).
