# prompt-clarifier

**Una skill per Hermes Agent e Claude Code che controlla un prompt abbozzato prima che l'agente lo esegua.**
Verifica il prompt rispetto a 4 criteri (assenza di ambiguità, completezza, dati di input, risultato atteso), pone domande di chiarimento come schede native `clarify`, compone il prompt rifinito con assunzioni esplicite e — dopo una conferma esplicita — esegue l'attività e affida il risultato a una verifica di accettazione indipendente.

[English](../../README.md) · [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Cosa fa

1. **Controlla** il prompt abbozzato rispetto a 4 criteri e separa ciò che è dichiarato, ciò che è deducibile dai file e ciò che è una lacuna reale.
2. **Chiede** solo le lacune: una scheda `clarify` contiene 1–5 domande, fino a 10 per esecuzione; ogni domanda ha una frase completa, una riga "why I ask", una riga "if otherwise" e fino a 4 opzioni con quella consigliata per prima. Una domanda saltata ricade sull'opzione consigliata e viene elencata come presa per default.
3. **Compone** il prompt rifinito con un blocco "Assumptions", un elenco "Values" in cui ogni numero ha una fonte e i valori predefiniti presi allo scadere del timeout.
4. **Conferma** con una scheda `clarify` ("Run it?" — solo un esplicito "Yes, run it" avvia l'attività).
5. **Esegue** l'attività e consegna il risultato a un agente di accettazione separato (fino a 3 cicli di rilavorazione).

## Requisiti

- Hermes Agent o Claude Code;
- agenti separati per i passaggi di analisi, ricontrollo e accettazione (Hermes `delegate_task`, sottoagenti di Claude Code) — senza di essi la skill funziona comunque e dichiara "analysis not delegated" nell'output;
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

Oppure chiedi al tuo agente: "Installa la skill prompt-clarifier da questo repository seguendo docs/AGENT-INSTALL.md."

Dettagli, opzioni, installazione manuale, aggiornamento e rimozione: [docs/INSTALL.md](INSTALL.md).

## Documentazione

| Documento | Cosa copre |
|---|---|
| [docs/INSTALL.md](INSTALL.md) | installazione, opzioni, cartella dati, aggiornamento, rimozione |
| [docs/USAGE.md](USAGE.md) | come richiamarla e cosa si ottiene |
| [docs/HOW-IT-WORKS.md](HOW-IT-WORKS.md) | le 9 fasi, agenti separati, regole, accettazione, diario |
| [docs/AGENT-INSTALL.md](AGENT-INSTALL.md) | un percorso breve per un agente che installa la skill da un prompt |

Traduzioni: [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Struttura del repository

```text
prompt-clarifier/   the skill: SKILL.md, references/, templates/, scripts/
install/            install.sh and install.ps1
docs/               documentation (English source plus ru, de, fr, es, it)
```

## Licenza

[Apache License 2.0](../../LICENSE) — vedi anche [NOTICE](../../NOTICE) e [THIRD-PARTY-NOTICES.md](../../THIRD-PARTY-NOTICES.md).
