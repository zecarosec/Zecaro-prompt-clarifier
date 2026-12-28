# Installazione

prompt-clarifier è una cartella di file di testo più uno script Python facoltativo. L'installer la copia nella cartella delle skill di Hermes Agent o Claude Code e inserisce il percorso della cartella dati in `SKILL.md`.

## Cosa fa l'installer

1. Copia `prompt-clarifier/` nella cartella delle skill di destinazione.
2. Sposta una copia precedente della skill in `skill-backups/prompt-clarifier.bak-<timestamp>` accanto alla cartella skills (fuori dall'albero delle skill scansionato da Hermes).
3. Sostituisce il segnaposto `[data folder]` nella `SKILL.md` installata con il percorso passato tramite `--data` / `-Data`.
4. Crea la struttura della cartella dati se manca: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
5. Stampa la riga di `hermes skills list` quando `hermes` è nel PATH.

## Requisiti

- Hermes Agent o Claude Code.
- bash (macOS, Linux, WSL, Git Bash su Windows) o PowerShell 5+ (Windows).
- Python non è richiesto: l'installer usa Python solo se è presente, altrimenti `sed`.

## Installazione con l'installer (Hermes)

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

Dove viene installata: `$HERMES_HOME/skills/productivity/prompt-clarifier`. Quando `HERMES_HOME` non è impostata: `~/.hermes` su macOS e Linux, `%LOCALAPPDATA%\hermes` su Windows.

## Installazione per Claude Code

bash:

```bash
bash install/install.sh --claude --data "$HOME/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Claude -Data "$HOME\prompt-clarifier-data"
```

La destinazione è `~/.claude/skills/prompt-clarifier`.

## Opzioni dell'installer

| Opzione (bash) | Opzione (PowerShell) | Significato |
|---|---|---|
| `--data <dir>` | `-Data <dir>` | la cartella dati; sostituisce `[data folder]` in `SKILL.md` |
| `--claude` | `-Claude` | installa per Claude Code (`~/.claude/skills`) |
| `--hermes` | — | installa per Hermes (predefinito) |
| `--to <dir>` | `-To <dir>` | installa in una radice delle skill personalizzata |
| `-h`, `--help` | — | mostra l'aiuto |

## Senza l'installer

Copia la cartella e sostituisci il segnaposto a mano:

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

## La cartella dati

La cartella dati è dove la skill conserva i suoi file di lavoro. Creala una volta:

```bash
mkdir -p "/path/to/prompt-clarifier-data/sources/inputs" \
         "/path/to/prompt-clarifier-data/artifacts" \
         "/path/to/prompt-clarifier-data/runs"
touch "/path/to/prompt-clarifier-data/runs/journal.md"
```

- `sources/inputs/` — prompt abbozzati e file di input;
- `artifacts/<YYYY-MM-DD>-<topic>/` — risultati delle esecuzioni e file di passaggio `prompt.md`;
- `runs/journal.md` — il diario delle esecuzioni in sola aggiunta.

## Installazione da un prompt per l'agente

Chiedi al tuo agente di installare la skill. L'istruzione breve per l'agente è [AGENT-INSTALL.md](AGENT-INSTALL.md).

## Verifica

```bash
hermes skills list --source local
```

La lista dovrebbe mostrare `prompt-clarifier | productivity | local | enabled`. Poi apri una nuova chat e scrivi "clarify this prompt: ..." oppure «уточни задачу: ...».

## Aggiornamento

Esegui di nuovo l'installer dopo aver scaricato la nuova versione: la copia precedente viene conservata come `skill-backups/prompt-clarifier.bak-<timestamp>`. La cartella dati non viene toccata.

## Disinstallazione

```bash
rm -rf "$HERMES_HOME/skills/productivity/prompt-clarifier"
```

La cartella dati resta.

## Risoluzione dei problemi

- **La skill non compare nell'elenco.** Riavvia Hermes Desktop (oppure esegui `/exit` e avvia di nuovo `hermes`) affinché la skill compaia nelle nuove chat.
- **SKILL.md contiene ancora `[data folder]`.** L'installer è stato eseguito senza `--data` / `-Data`; rieseguilo con l'opzione o sostituisci il segnaposto a mano.
- **`hermes skills list` tronca i nomi lunghi.** Confronta tramite il prefisso.
