# Installare Zecaro Prompt Clarifier da un prompt per l'agente

Questa pagina è scritta per un agente AI a cui la persona ha chiesto di installare la skill Zecaro prompt clarifier. Segui i passaggi qui sotto e riferisci cosa hai fatto.

## La richiesta della persona

La persona dice qualcosa come:

> Installa la skill Zecaro prompt clarifier da <repository or folder path> per <harness: Hermes Agent / Claude Code / Codex CLI / DeepSeek Harness / ZCode / OpenCode / ...>. Usa la cartella dati <path>.

Se la persona non ha indicato la cartella dati, chiedigliela oppure scegli `<home>/prompt-clarifier-data` e dillo.

## Passaggi

1. Trova i file della skill: il repository (o un clone locale) contiene `prompt-clarifier/SKILL.md` e `install/install.sh` (oppure `install/install.ps1`).
2. Crea la cartella dati se non esiste: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
3. Esegui l'installer con la cartella dati:

```bash
bash install/install.sh --data "/path/to/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Data "C:\path\to\prompt-clarifier-data"
```

Aggiungi l'opzione di destinazione dell'harness: `--claude` / `-Claude` (Claude Code), `--agents` / `-Agents` (la radice universale `~/.agents/skills` letta da Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw con la sua cartella di stato predefinita, Gemini CLI, Copilot CLI, Antigravity e Kilo Code), `--codex` / `-Codex`, `--dsh` / `-Dsh`, `--zcode` / `-Zcode`, `--opencode` / `-Opencode`, `--openclaw` / `-Openclaw`, `--cursor` / `-Cursor`, `--copilot` / `-Copilot`, `--gemini` / `-Gemini`, `--antigravity` / `-Antigravity`; `--hermes` / `-Hermes` è il valore predefinito. Aggiungi `--to <dir>` / `-To <dir>` per una radice delle skill personalizzata.

4. Se non puoi eseguire l'installer, copia `prompt-clarifier/` nella radice delle skill dell'harness (`<HERMES_HOME>/skills/productivity/`, `~/.claude/skills/`, `~/.agents/skills/` oppure la cartella della tabella delle destinazioni in [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md)) e sostituisci `[data folder]` nella `SKILL.md` installata con il percorso della cartella dati.
5. Verifica: per Hermes esegui `hermes skills list --source local` (la riga `prompt-clarifier | productivity | local | enabled` deve essere presente); per qualsiasi harness controlla che nella `SKILL.md` installata non sia rimasto `[data folder]` e che la skill compaia nell'harness (Claude Code `/prompt-clarifier`; Codex `/skills`; ZCode e OpenCode menu `/`; OpenClaw `/prompt-clarifier` o `/skill prompt-clarifier`).
6. Riferisci: dove è stata installata la skill, quale cartella dati è stata impostata, l'output della verifica e che serve una nuova chat o sessione perché la skill compaia.
