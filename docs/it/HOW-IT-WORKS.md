# Come funziona

## Fasi

| # | Fase | Cosa si ottiene |
|---|---|---|
| 1 | Controllo | una mappa su 4 criteri: assenza di ambiguità, completezza, dati di input, risultato atteso |
| 2 | Utilizzabile / non utilizzabile | "usable, no questions" oppure un elenco di lacune |
| 3 | Domande | scheda/e dello strumento di domande: fino al limite dell'harness per chiamata (Hermes 5, Claude Code/ZCode 4, Codex 3, OpenClaw 3), campi strutturati visualizzati su righe separate |
| 4 | Composizione | `package.md` nella cartella dell'esecuzione: il prompt rifinito e il blocco "Assumptions" |
| 4a | Valori | ogni valore tecnico e di contenuto con la sua fonte |
| 4b | Controllo dei valori | verdetto per ogni valore: con fonte, predefinito, contraddice la sua fonte, senza fonte |
| 5 | Ricontrollo | "usable" oppure nuove domande |
| 6 | Passaggio di consegne | il prompt, le assunzioni e un esplicito "Yes, run it" |
| 7 | Esecuzione | il risultato dell'attività in `artifacts/<YYYY-MM-DD>-<topic>/` |

## Agenti separati

- **Analisi** (fasi 1, 3, 4) è svolta da un agente separato con un contesto pulito; l'orchestratore si limita a mostrare le sue domande e a inoltrare le risposte alla lettera. L'agente di analisi viene continuato con le risposte dove l'harness può continuare un agente (Hermes `delegate_task` continue, Codex `send_input`, DeepSeek Harness `send_message`, OpenCode `subagent` con sessionID, OpenClaw `sessions_send`); in Claude Code, ZCode, Cursor e Copilot CLI un nuovo agente di composizione riceve il brief completo e la sostituzione viene dichiarata.
- **Ricontrollo** (fase 5) va a un altro agente separato, mai al compositore.
- **Accettazione** è un terzo agente che riceve solo l'input, il risultato e le regole di accettazione.
- Se un agente separato non è disponibile, la skill fa il lavoro da sola e lo dichiara nell'output ("analysis not delegated", "re-check not delegated").

## File della skill

| File | Cosa contiene |
|---|---|
| `SKILL.md` | l'istruzione per l'agente: fasi, regole delle domande, passaggio di consegne, diario |
| `references/rules.md` | 63 regole numerate con cause, controlli e fonti |
| `references/stages.md` | la mappa delle fasi: input, output, esecutori, accettazione, regole in caso di errore |
| `references/acceptance.md` | le regole di accettazione per l'agente di accettazione indipendente |
| `references/samples.md` | tecniche prese in prestito da progetti aperti e perché funzionano |
| `references/harnesses.md` | le porte di ogni harness: strumenti di domande, delega, corrispondenza dei risultati, limiti, cartelle di installazione |
| `references/zecaro-project.md` | un esempio di dossier di dominio per una famiglia di progetti |
| `templates/analysis-questions.schema.json` | lo schema di output dell'agente di analisi |
| `scripts/calendar.py` | l'helper per i blocchi di date e calendario |

## Diario e revisione periodica

Ogni esecuzione aggiunge una voce a `runs/journal.md` in un formato fisso (versione della skill, input, risultato, delega, accettazione, costo per fase, modifiche della persona, costo totale, tempo). Una revisione settimanale legge il diario e `artifacts/` e scrive un rapporto in `runs/review-<YYYY-MM-DD>.md` con cifre, esecuzioni migliori e peggiori, notizie di mercato e al massimo 3 modifiche supportate da prove.

## Budget

Un'esecuzione costa circa $0.0065 al massimo secondo i prezzi DeepSeek al 2026-11-25; con la modalità di ragionamento si assuma x2–3. Il limite per esecuzione è $0.10 (stima; massimo misurato $0.10, media $0.051 su 16 esecuzioni). Le chiavi sono gestite dall'harness, non dalla skill (Hermes `hermes auth`; Claude Code accesso o `ANTHROPIC_API_KEY`; Codex accesso o `OPENAI_API_KEY`; DeepSeek Harness e ZCode accesso proprio; OpenClaw chiavi del provider nella sua configurazione) e non vengono mai stampate. Il costo viene indicato solo quando l'harness lo riporta; altrimenti è marcato come stima.

## Regole e onestà

Il regolamento completo è `references/rules.md`; le regole di accettazione sono `references/acceptance.md`. Quando la delega fallisce o manca un soggetto, la skill lo dichiara nell'output invece di sostituire in silenzio.
