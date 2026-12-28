# prompt-clarifier über einen Agenten-Prompt installieren

Diese Seite ist für einen KI-Agenten geschrieben, den die Person gebeten hat, den Skill prompt-clarifier zu installieren. Folgen Sie den Schritten unten und berichten Sie, was Sie getan haben.

## Die Anfrage der Person

Die Person sagt etwa:

> Installiere den Skill prompt-clarifier aus <Repository- oder Ordnerpfad> für Hermes Agent (oder Claude Code). Verwende den Datenordner <Pfad>.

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

Fügen Sie `--claude` / `-Claude` hinzu, um für Claude Code zu installieren; fügen Sie `--to <dir>` / `-To <dir>` für ein eigenes Skills-Root hinzu.

4. Wenn Sie das Installationsprogramm nicht ausführen können, kopieren Sie `prompt-clarifier/` nach `<HERMES_HOME>/skills/productivity/` (oder `~/.claude/skills/`) und ersetzen Sie `[data folder]` in der installierten `SKILL.md` durch den Pfad des Datenordners.
5. Überprüfen Sie: Führen Sie `hermes skills list --source local` aus (die Zeile `prompt-clarifier | productivity | local | enabled` muss vorhanden sein) oder prüfen Sie, dass die installierte `SKILL.md` kein `[data folder]` mehr enthält.
6. Berichten Sie: wohin der Skill installiert wurde, welcher Datenordner gesetzt wurde, die Ausgabe der Überprüfung und dass ein neuer Chat nötig ist, damit der Skill erscheint.
