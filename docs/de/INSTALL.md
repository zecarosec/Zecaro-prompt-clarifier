# Installation

prompt-clarifier ist ein Ordner mit Textdateien plus einem optionalen Python-Skript. Das Installationsprogramm kopiert ihn in den Skills-Ordner von Hermes Agent oder Claude Code und trägt den Pfad des Datenordners in `SKILL.md` ein.

## Was das Installationsprogramm tut

1. Kopiert `prompt-clarifier/` in den Ziel-Skills-Ordner.
2. Verschiebt eine frühere Kopie des Skills zur Seite nach `skill-backups/prompt-clarifier.bak-<timestamp>` neben dem skills-Ordner (außerhalb des Skill-Baums, den Hermes scannt).
3. Ersetzt den Platzhalter `[data folder]` in der installierten `SKILL.md` durch den über `--data` / `-Data` übergebenen Pfad.
4. Legt die Struktur des Datenordners an, wenn sie fehlt: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
5. Gibt die Zeile `hermes skills list` aus, wenn `hermes` im PATH liegt.

## Voraussetzungen

- Hermes Agent oder Claude Code.
- bash (macOS, Linux, WSL, Git Bash unter Windows) oder PowerShell 5+ (Windows).
- Python ist nicht erforderlich: Das Installationsprogramm nutzt Python nur, wenn es vorhanden ist, sonst `sed`.

## Installation mit dem Installationsprogramm (Hermes)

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

Wohin es geht: `$HERMES_HOME/skills/productivity/prompt-clarifier`. Wenn `HERMES_HOME` nicht gesetzt ist: `~/.hermes` unter macOS und Linux, `%LOCALAPPDATA%\hermes` unter Windows.

## Installation für Claude Code

bash:

```bash
bash install/install.sh --claude --data "$HOME/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Claude -Data "$HOME\prompt-clarifier-data"
```

Das Ziel ist `~/.claude/skills/prompt-clarifier`.

## Optionen des Installationsprogramms

| Flag (bash) | Flag (PowerShell) | Bedeutung |
|---|---|---|
| `--data <dir>` | `-Data <dir>` | der Datenordner; ersetzt `[data folder]` in `SKILL.md` |
| `--claude` | `-Claude` | Installation für Claude Code (`~/.claude/skills`) |
| `--hermes` | — | Installation für Hermes (Standard) |
| `--to <dir>` | `-To <dir>` | Installation in ein eigenes Skills-Root |
| `-h`, `--help` | — | Hilfe anzeigen |

## Ohne das Installationsprogramm

Kopieren Sie den Ordner und ersetzen Sie den Platzhalter von Hand:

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

## Der Datenordner

Der Datenordner ist der Ort, an dem der Skill seine Arbeitsdateien ablegt. Legen Sie ihn einmal an:

```bash
mkdir -p "/path/to/prompt-clarifier-data/sources/inputs" \
         "/path/to/prompt-clarifier-data/artifacts" \
         "/path/to/prompt-clarifier-data/runs"
touch "/path/to/prompt-clarifier-data/runs/journal.md"
```

- `sources/inputs/` — Prompt-Entwürfe und Eingabedateien;
- `artifacts/<YYYY-MM-DD>-<topic>/` — Ergebnisse von Durchläufen und `prompt.md`-Übergabedateien;
- `runs/journal.md` — das fortlaufend ergänzte Lauf-Journal.

## Installation über einen Agenten-Prompt

Bitten Sie Ihren Agenten, den Skill zu installieren. Die kurze Anweisung für den Agenten ist [AGENT-INSTALL.md](AGENT-INSTALL.md).

## Überprüfen

```bash
hermes skills list --source local
```

Die Liste sollte `prompt-clarifier | productivity | local | enabled` zeigen. Öffnen Sie dann einen neuen Chat und sagen Sie "clarify this prompt: ..." oder «уточни задачу: ...».

## Aktualisierung

Führen Sie das Installationsprogramm nach dem Abrufen der neuen Version erneut aus: Die vorherige Kopie bleibt als `skill-backups/prompt-clarifier.bak-<timestamp>` erhalten. Der Datenordner wird nicht angefasst.

## Deinstallation

```bash
rm -rf "$HERMES_HOME/skills/productivity/prompt-clarifier"
```

Der Datenordner bleibt erhalten.

## Fehlerbehebung

- **Der Skill wird nicht aufgeführt.** Starten Sie Hermes Desktop neu (oder führen Sie `/exit` aus und starten Sie `hermes` erneut), damit der Skill in neuen Chats erscheint.
- **`SKILL.md` enthält noch `[data folder]`.** Das Installationsprogramm lief ohne `--data` / `-Data`; führen Sie es mit dem Flag erneut aus oder ersetzen Sie den Platzhalter von Hand.
- **`hermes skills list` kürzt lange Namen.** Vergleichen Sie über das Präfix.
