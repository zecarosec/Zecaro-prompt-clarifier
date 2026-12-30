# Zecaro Prompt Clarifier über einen Agenten-Prompt installieren

Diese Seite ist für einen KI-Agenten geschrieben, den die Person gebeten hat, den Skill Zecaro prompt clarifier zu installieren. Folgen Sie den Schritten unten und berichten Sie, was Sie getan haben.

## Die Anfrage der Person

Die Person sagt etwa:

> Installiere den Skill Zecaro prompt clarifier aus <Repository- oder Ordnerpfad> für <Harness: Hermes Agent / Claude Code / Codex CLI / DeepSeek Harness / ZCode / OpenCode / ...>. Verwende den Datenordner <Pfad>.

Wenn die Person den Datenordner nicht genannt hat, fragen Sie danach oder wählen Sie `<home>/prompt-clarifier-data` und sagen Sie es.

## Schritte

1. Finden Sie die Skill-Dateien: das Repository (oder eine lokale Kopie) enthält `prompt-clarifier/SKILL.md` und `install/install.sh` (oder `install/install.ps1`).
2. Legen Sie den Datenordner an, falls er nicht existiert: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
3. Führen Sie das Installationsprogramm mit dem Datenordner aus:

```bash
bash install/install.sh --data "/path/to/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Data "C:\path\to\prompt-clarifier-data"
```

Fügen Sie das Zielflag des Harness hinzu: `--claude` / `-Claude` (Claude Code), `--agents` / `-Agents` (das universelle Root `~/.agents/skills`, das Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw mit seinem Standard-State-Ordner, Gemini CLI, Copilot CLI, Antigravity und Kilo Code lesen), `--codex` / `-Codex`, `--dsh` / `-Dsh`, `--zcode` / `-Zcode`, `--opencode` / `-Opencode`, `--openclaw` / `-Openclaw`, `--cursor` / `-Cursor`, `--copilot` / `-Copilot`, `--gemini` / `-Gemini`, `--antigravity` / `-Antigravity`; `--hermes` / `-Hermes` ist der Standard. Fügen Sie `--to <dir>` / `-To <dir>` für ein eigenes Skills-Root hinzu.

4. Wenn Sie das Installationsprogramm nicht ausführen können, kopieren Sie `prompt-clarifier/` in das Skills-Root des Harness (`<HERMES_HOME>/skills/productivity/`, `~/.claude/skills/`, `~/.agents/skills/` oder den Ordner aus der Zieltabelle in [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md)) und ersetzen Sie `[data folder]` in der installierten `SKILL.md` durch den Pfad des Datenordners.
5. Überprüfen Sie: Führen Sie für Hermes `hermes skills list --source local` aus (die Zeile `prompt-clarifier | productivity | local | enabled` muss vorhanden sein); prüfen Sie für jedes Harness, dass die installierte `SKILL.md` kein `[data folder]` mehr enthält und dass der Skill im Harness erscheint (Claude Code `/prompt-clarifier`; Codex `/skills`; ZCode und OpenCode `/`-Menü; OpenClaw `/prompt-clarifier` oder `/skill prompt-clarifier`).
6. Berichten Sie: wohin der Skill installiert wurde, welcher Datenordner gesetzt wurde, die Ausgabe der Überprüfung und dass ein neuer Chat oder eine neue Sitzung nötig ist, damit der Skill erscheint.
