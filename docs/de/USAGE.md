# Verwendung

## Aufruf

Sagen Sie in der Sprache, in der Sie den Prompt schreiben werden, was Sie wollen:

- "check my prompt", "clarify this prompt", "turn this into an agent task";
- «уточни», «уточни задачу», «подумай как», «проверь мой промпт», «уточни промпт»;
- oder geben Sie `/prompt-clarifier` ein (in Codex CLI, ZCode und OpenClaw `$prompt-clarifier`; Codex führt es auch unter `/skills` auf; OpenClaw außerdem `/skill prompt-clarifier`) und fügen den Entwurf ein.

Zecaro prompt clarifier läuft in Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI und Antigravity; die Tool-Namen und Grenzen jedes Harness stehen in [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md).

Rufen Sie es nicht auf, wenn der Prompt bereits vollständig ist und Sie nur die Aufgabe erledigt haben wollen, oder wenn Sie eine Antwort statt eines Prompts brauchen.

## Was passiert

1. **Prüfung.** Der Entwurf wird anhand von 4 Kriterien geprüft: Eindeutigkeit, Vollständigkeit, Eingabedaten, erwartetes Ergebnis. Was bereits genannt oder aus Dateien ableitbar ist, wird nicht erfragt.
2. **Fragen.** Nur echte Lücken werden zu Fragen. Eine Ask-Tool-Karte trägt 1–5 Fragen (Grenzen je Harness: Hermes 5, Claude Code und ZCode 4, Codex und OpenClaw 3), bis zu 10 pro Durchlauf. Jede Frage zeigt die Gruppe oder den Header, den Fragesatz, "Why I ask" und "If otherwise" sowie bis zu 4 Optionen mit der empfohlenen zuerst. "Other" ist eingebaut — tragen Sie dort Ihre eigene Antwort ein.
3. **Ihre Antwort oder der Standardwert.** Eine übersprungene Frage übernimmt die empfohlene Option und wird in die Liste "Taken by default" geschrieben. Eine geleerte Karte (`cancelled`) bricht den Durchlauf ab. Eine abgelaufene Karte behält die gesperrten Antworten und setzt den Rest auf Standard. Eine Karte, die das Harness selbst schließt (Claude Code nach etwa 60 Sekunden, ZCode nach 5 Minuten, OpenClaw mit `no_answer`), gilt als übersprungen.
4. **Zusammenstellung.** Sie erhalten den verfeinerten Prompt, die Liste "Assumptions", die Liste "Values" und "Taken by default".
5. **Bestätigung.** Eine Ask-Tool-Karte fragt "Run it?" mit "Yes, run it" an erster Stelle. Nur ein ausdrückliches "Yes, run it" startet die Aufgabe — die Bestätigung wird nie auf einen Standardwert gesetzt.
6. **Ergebnis.** Die Aufgabe läuft und das Ergebnis wird unter `artifacts/<YYYY-MM-DD>-<topic>/` gespeichert, danach geht es in eine unabhängige Abnahme (bis zu 3 Nacharbeitsrunden).

## Was Sie bekommen

- das Protokoll von Fragen und Antworten (Frage, "If otherwise", empfohlene Option, Antwort, Status);
- den zusammengestellten Prompt mit expliziten Annahmen;
- die Liste der Werte mit einer Quelle für jede Zahl;
- die für unbeantwortete Fragen übernommenen Standardwerte;
- das Aufgabenergebnis mit "What was verified and what was not".

## Sprache

Der Skill antwortet in der Sprache Ihres Prompts. Wenn Sie eine Sprache ausdrücklich nennen ("answer in German"), wechselt er in diese Sprache. Interne Aufzeichnungen (Journal, feste Abschnittsbezeichnungen) bleiben auf Englisch.

## Grenzen

- bis zu 10 Fragen pro Durchlauf; Grenzen pro Aufruf: Hermes 5, Claude Code und ZCode 4, Codex 3 (dort sind Optionen Pflicht, 2–3), OpenClaw 3 (2–4); bis zu 4 explizite Optionen pro Frage;
- bis zu 3 Abnahmerunden, danach entscheidet ein Mensch;
- die Bestätigung wird nie auf einen Standardwert gesetzt.

## Wenn Fragen übersprungen werden

Wenn alle 4 Kriterien bereits abgedeckt sind, gibt es keine Fragen — der Skill fragt sofort die Bestätigung ab und führt dann die Aufgabe aus.
