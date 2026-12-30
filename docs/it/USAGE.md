# Uso

## Come richiamarla

Di' cosa vuoi nella lingua in cui scriverai il prompt:

- "check my prompt", "clarify this prompt", "turn this into an agent task";
- «уточни», «уточни задачу», «подумай как», «проверь мой промпт», «уточни промпт»;
- oppure digita `/prompt-clarifier` (in Codex CLI, ZCode e OpenClaw: `$prompt-clarifier`; Codex lo mostra anche in `/skills`; OpenClaw accetta anche `/skill prompt-clarifier`) e incolla l'abbozzo.

Zecaro prompt clarifier funziona in Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI e Antigravity; i nomi degli strumenti e i limiti di ciascun harness sono in [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md).

Non richiamarla quando il prompt è già completo e vuoi solo che l'attività venga svolta, o quando hai bisogno di una risposta più che di un prompt.

## Cosa succede

1. **Controllo.** L'abbozzo viene verificato rispetto a 4 criteri: assenza di ambiguità, completezza, dati di input, risultato atteso. Su ciò che è già dichiarato o deducibile dai file non si fanno domande.
2. **Domande.** Solo le lacune reali diventano domande. Una scheda dello strumento di domande contiene 1–5 domande (limiti per harness: Hermes 5, Claude Code e ZCode 4, Codex e OpenClaw 3), fino a 10 per esecuzione. Ogni domanda mostra il gruppo o l'intestazione, la frase della domanda, "Why I ask" e "If otherwise", e fino a 4 opzioni con quella consigliata per prima. "Other" è integrato — digita lì la tua risposta.
3. **La tua risposta, o il valore predefinito.** Una domanda saltata prende l'opzione consigliata e viene scritta nell'elenco "Taken by default". Una scheda chiusa (`cancelled`) interrompe l'esecuzione. Una scheda scaduta per timeout conserva le risposte che hai bloccato e imposta per default le altre. Una scheda chiusa dall'harness stesso (Claude Code dopo circa 60 secondi, ZCode dopo 5 minuti, OpenClaw che restituisce `no_answer`) conta come saltata.
4. **Composizione.** Ottieni il prompt rifinito, l'elenco "Assumptions", l'elenco "Values" e "Taken by default".
5. **Conferma.** Una scheda dello strumento di domande chiede "Run it?" con "Yes, run it" per prima. Solo un esplicito "Yes, run it" avvia l'attività — la conferma non viene mai impostata per default.
6. **Risultato.** L'attività viene eseguita e il risultato viene salvato in `artifacts/<YYYY-MM-DD>-<topic>/`, poi passa a una verifica di accettazione indipendente (fino a 3 cicli di rilavorazione).

## Cosa ottieni

- il registro di domande e risposte (domanda, "if otherwise", opzione consigliata, risposta, stato);
- il prompt composto con assunzioni esplicite;
- l'elenco dei valori con una fonte per ogni numero;
- i valori predefiniti presi per le domande senza risposta;
- il risultato dell'attività con "What was verified and what was not".

## Lingua

La skill risponde nella lingua del tuo prompt. Se nomini esplicitamente una lingua ("answer in German"), passa a quella lingua. I registri interni (diario, etichette fisse delle sezioni) restano in inglese.

## Limiti

- fino a 10 domande per esecuzione; limiti per chiamata: Hermes 5, Claude Code e ZCode 4, Codex 3 (lì le opzioni sono obbligatorie, 2–3), OpenClaw 3 (2–4); fino a 4 opzioni esplicite per domanda;
- fino a 3 cicli di accettazione, poi decide una persona;
- la conferma non viene mai impostata per default.

## Quando le domande vengono saltate

Se tutti e 4 i criteri sono già coperti, non ci sono domande — la skill chiede subito la conferma e poi esegue l'attività.
