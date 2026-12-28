# Installare prompt-clarifier da un prompt per l'agente

Questa pagina è scritta per un agente AI a cui la persona ha chiesto di installare la skill prompt-clarifier. Segui i passaggi qui sotto e riferisci cosa hai fatto.

## La richiesta della persona

La persona dice qualcosa come:

> Installa la skill prompt-clarifier da <repository or folder path> per Hermes Agent (o Claude Code). Usa la cartella dati <path>.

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

Aggiungi `--claude` / `-Claude` per installare per Claude Code; aggiungi `--to <dir>` / `-To <dir>` per una radice delle skill personalizzata.

4. Se non puoi eseguire l'installer, copia `prompt-clarifier/` in `<HERMES_HOME>/skills/productivity/` (oppure `~/.claude/skills/`) e sostituisci `[data folder]` nella `SKILL.md` installata con il percorso della cartella dati.
5. Verifica: esegui `hermes skills list --source local` (la riga `prompt-clarifier | productivity | local | enabled` deve essere presente) oppure controlla che nella `SKILL.md` installata non sia rimasto `[data folder]`.
6. Riferisci: dove è stata installata la skill, quale cartella dati è stata impostata, l'output della verifica e che serve una nuova chat perché la skill compaia.
