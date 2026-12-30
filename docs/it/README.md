# Zecaro Prompt Clarifier

**Zecaro prompt clarifier è una skill per agenti di programmazione — Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI, Antigravity e altri harness dello standard Agent Skills — che controlla un prompt abbozzato prima che l'agente lo esegua.**
Verifica il prompt rispetto a 4 criteri (assenza di ambiguità, completezza, dati di input, risultato atteso), pone domande di chiarimento tramite lo strumento di domande dell'harness (`clarify` in Hermes, `AskUserQuestion` in Claude Code e ZCode, `request_user_input` in Codex, `ask_user_question` in DeepSeek Harness, `question` in OpenCode, `ask_user` in OpenClaw, Copilot CLI e Gemini CLI, un blocco di testo se l'harness non ne ha), compone il prompt rifinito con assunzioni esplicite e — dopo una conferma esplicita — esegue l'attività e affida il risultato a una verifica di accettazione indipendente.

[English](../../README.md) · [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Cosa fa

1. **Controlla** il prompt abbozzato rispetto a 4 criteri e separa ciò che è dichiarato, ciò che è deducibile dai file e ciò che è una lacuna reale.
2. **Chiede** solo le lacune: una scheda dello strumento di domande contiene 1–5 domande (limiti per harness: Hermes 5, Claude Code e ZCode 4, Codex e OpenClaw 3), fino a 10 per esecuzione; ogni domanda ha una frase completa, una riga "why I ask", una riga "if otherwise" e fino a 4 opzioni con quella consigliata per prima. Una domanda saltata ricade sull'opzione consigliata e viene elencata come presa per default.
3. **Compone** il prompt rifinito con un blocco "Assumptions", un elenco "Values" in cui ogni numero ha una fonte e i valori predefiniti presi allo scadere del timeout.
4. **Conferma** con una scheda dello strumento di domande ("Run it?" — solo un esplicito "Yes, run it" avvia l'attività).
5. **Esegue** l'attività e consegna il risultato a un agente di accettazione separato (fino a 3 cicli di rilavorazione).

## Requisiti

- Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI, Antigravity o un altro harness che legge `SKILL.md` da `.agents/skills` (le porte di ogni harness: [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md));
- agenti separati per i passaggi di analisi, ricontrollo e accettazione (Hermes `delegate_task`; Codex `spawn_agent`; DeepSeek Harness `subagent`; OpenCode `subagent`; OpenClaw `sessions_spawn`; sottoagenti di Claude Code, ZCode, Cursor e Copilot CLI) — senza di essi la skill funziona comunque e dichiara "analysis not delegated" nell'output;
- Python 3.8+ — facoltativo, solo per l'helper di date `scripts/calendar.py`.

## Installazione

Dalla riga di comando (bash — macOS, Linux, WSL, Git Bash):

```bash
bash install/install.sh --data "$HOME/prompt-clarifier-data"
```

PowerShell (Windows):

```powershell
.\install\install.ps1 -Data "$HOME\prompt-clarifier-data"
```

Per gli altri harness aggiungi l'opzione di destinazione: `--claude` (Claude Code), `--agents` (la radice universale `~/.agents/skills` letta da Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw con la sua cartella di stato predefinita, Gemini CLI, Copilot CLI, Antigravity e Kilo Code), `--codex`, `--dsh`, `--zcode`, `--opencode`, `--openclaw`, `--cursor`, `--copilot`, `--gemini`, `--antigravity`; PowerShell: `-Claude`, `-Agents`, `-Codex`, `-Dsh`, `-Zcode`, `-Opencode`, `-Openclaw`, `-Cursor`, `-Copilot`, `-Gemini`, `-Antigravity`. La tabella delle opzioni è in [docs/INSTALL.md](INSTALL.md).

Oppure chiedi al tuo agente: "Installa la skill Zecaro prompt clarifier da questo repository seguendo docs/AGENT-INSTALL.md."

Dettagli, opzioni, installazione manuale, aggiornamento e rimozione: [docs/INSTALL.md](INSTALL.md).

## Documentazione

| Documento | Cosa copre |
|---|---|
| [docs/INSTALL.md](INSTALL.md) | installazione, opzioni, cartella dati, aggiornamento, rimozione |
| [docs/USAGE.md](USAGE.md) | come richiamarla e cosa si ottiene |
| [docs/HOW-IT-WORKS.md](HOW-IT-WORKS.md) | le 9 fasi, agenti separati, regole, accettazione, diario |
| [docs/AGENT-INSTALL.md](AGENT-INSTALL.md) | un percorso breve per un agente che installa la skill da un prompt |
| [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md) | porte di ogni harness: strumenti di domande, delega, corrispondenza dei risultati, limiti, cartelle di installazione |

Traduzioni: [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Struttura del repository

```text
prompt-clarifier/   the skill: SKILL.md, references/, templates/, scripts/
install/            install.sh and install.ps1
docs/               documentation (English source plus ru, de, fr, es, it)
```

## Licenza

[Apache License 2.0](../../LICENSE) — vedi anche [NOTICE](../../NOTICE) e [THIRD-PARTY-NOTICES.md](../../THIRD-PARTY-NOTICES.md).
