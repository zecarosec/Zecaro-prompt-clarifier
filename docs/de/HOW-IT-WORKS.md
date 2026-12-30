# Wie es funktioniert

## Stufen

| # | Stufe | Was dabei herauskommt |
|---|---|---|
| 1 | Prüfung | eine Karte über 4 Kriterien: Eindeutigkeit, Vollständigkeit, Eingabedaten, erwartetes Ergebnis |
| 2 | Verwendbar / nicht verwendbar | "usable, no questions" oder eine Liste von Lücken |
| 3 | Fragen | Ask-Tool-Karte(n): bis zur Grenze des Harness pro Aufruf (Hermes 5, Claude Code/ZCode 4, Codex 3, OpenClaw 3), strukturierte Felder auf eigenen Zeilen dargestellt |
| 4 | Zusammenstellung | `package.md` im Lauf-Ordner: der verfeinerte Prompt und der Block "Assumptions" |
| 4a | Werte | jeder technische und inhaltliche Wert mit seiner Quelle |
| 4b | Werteprüfung | Urteil pro Wert: belegt, Standardwert, widerspricht seiner Quelle, keine Quelle |
| 5 | Nachprüfung | "usable" oder neue Fragen |
| 6 | Übergabe | der Prompt, die Annahmen und ein ausdrückliches "Yes, run it" |
| 7 | Ausführung | das Aufgabenergebnis in `artifacts/<YYYY-MM-DD>-<topic>/` |

## Getrennte Agenten

- **Analyse** (Stufen 1, 3, 4) erledigt ein separater Agent mit sauberem Kontext; der Orchestrator stellt nur dessen Fragen dar und gibt die Antworten wortwörtlich weiter. Der Analyse-Agent wird mit den Antworten fortgeführt, wo das Harness einen Agenten fortsetzen kann (Hermes `delegate_task` continue, Codex `send_input`, DeepSeek Harness `send_message`, OpenCode `subagent` mit sessionID, OpenClaw `sessions_send`); in Claude Code, ZCode, Cursor und Copilot CLI erhält ein neuer Zusammenstellungs-Agent das vollständige Briefing, und die Ersetzung wird genannt.
- **Nachprüfung** (Stufe 5) geht an einen weiteren separaten Agenten, nie an den Zusammensteller.
- **Abnahme** ist ein dritter Agent, der nur die Eingabe, das Ergebnis und die Abnahmeregeln erhält.
- Wenn ein separater Agent nicht verfügbar ist, erledigt der Skill die Arbeit selbst und vermerkt das in der Ausgabe ("analysis not delegated", "re-check not delegated").

## Dateien des Skills

| Datei | Inhalt |
|---|---|
| `SKILL.md` | die Anweisung für den Agenten: Stufen, Fragenregeln, Übergabe, Journal |
| `references/rules.md` | 63 nummerierte Regeln mit Ursachen, Prüfungen und Quellen |
| `references/stages.md` | die Stufenkarte: Eingaben, Ausgaben, Ausführende, Abnahme, Regeln bei Fehlschlag |
| `references/acceptance.md` | die Abnahmeregeln für den unabhängigen Abnehmer |
| `references/samples.md` | Techniken, die aus offenen Projekten übernommen wurden, und warum sie funktionieren |
| `references/harnesses.md` | die Ports jedes Harness: Ask-Tools, Delegation, Ergebnisabbildung, Grenzen, Installationsordner |
| `references/zecaro-project.md` | ein Beispiel-Domänendossier für eine Projektfamilie |
| `templates/analysis-questions.schema.json` | das Ausgabeschema des Analyse-Agenten |
| `scripts/calendar.py` | das Hilfsskript für Datums- und Kalenderblöcke |

## Journal und regelmäßige Durchsicht

Jeder Durchlauf hängt einen Eintrag in festem Format an `runs/journal.md` an (Skill-Version, Eingabe, Ergebnis, Delegation, Abnahme, Kosten pro Stufe, Änderungen durch die Person, Gesamtkosten, Zeit). Eine wöchentliche Durchsicht liest das Journal und `artifacts/` und schreibt einen Bericht nach `runs/review-<YYYY-MM-DD>.md` mit Zahlen, den besten und schlechtesten Durchläufen, Marktnachrichten und höchstens 3 mit Belegen gestützten Änderungen.

## Budget

Ein Durchlauf kostet etwa $0.0065 zur Spitzenzeit zu DeepSeek-Preisen mit Stand 2026-11-25; im Denkmodus rechnen Sie mit x2–3. Die Grenze pro Durchlauf liegt bei $0.10 (Schätzung; gemessenes Maximum $0.10, Durchschnitt $0.051 über 16 Durchläufe). Schlüssel verwaltet das Harness, nicht der Skill (Hermes `hermes auth`; Claude Code Login oder `ANTHROPIC_API_KEY`; Codex Login oder `OPENAI_API_KEY`; DeepSeek Harness und ZCode eigener Login; OpenClaw Provider-Schlüssel in seiner Konfiguration), und sie werden nie ausgegeben. Kosten werden nur genannt, wenn das Harness sie meldet; sonst gelten sie als Schätzung.

## Regeln und Ehrlichkeit

Das vollständige Regelwerk ist `references/rules.md`; die Abnahmeregeln sind `references/acceptance.md`. Wenn die Delegation fehlschlägt oder ein Gegenstand fehlt, sagt der Skill das in der Ausgabe, statt stillschweigend zu ersetzen.
