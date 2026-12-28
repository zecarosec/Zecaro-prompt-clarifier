# Verwendung

## Aufruf

Sagen Sie in der Sprache, in der Sie den Prompt schreiben werden, was Sie wollen:

- "check my prompt", "clarify this prompt", "turn this into an agent task";
- «уточни», «уточни задачу», «подумай как», «проверь мой промпт», «уточни промпт»;
- oder geben Sie `/prompt-clarifier` ein und fügen den Entwurf ein.

Rufen Sie es nicht auf, wenn der Prompt bereits vollständig ist und Sie nur die Aufgabe erledigt haben wollen, oder wenn Sie eine Antwort statt eines Prompts brauchen.

## Was passiert

1. **Prüfung.** Der Entwurf wird anhand von 4 Kriterien geprüft: Eindeutigkeit, Vollständigkeit, Eingabedaten, erwartetes Ergebnis. Was bereits genannt oder aus Dateien ableitbar ist, wird nicht erfragt.
2. **Fragen.** Nur echte Lücken werden zu Fragen. Eine `clarify`-Karte trägt 1–5 Fragen, bis zu 10 pro Durchlauf. Jede Frage zeigt die Gruppe, den Fragesatz, "Why I ask" und "If otherwise" sowie bis zu 4 Optionen mit der empfohlenen zuerst. "Other" ist eingebaut — tragen Sie dort Ihre eigene Antwort ein.
3. **Ihre Antwort oder der Standardwert.** Eine übersprungene Frage übernimmt die empfohlene Option und wird in die Liste "Taken by default" geschrieben. Eine geleerte Karte (`cancelled`) bricht den Durchlauf ab. Eine abgelaufene Karte behält die gesperrten Antworten und setzt den Rest auf Standard.
4. **Zusammenstellung.** Sie erhalten den verfeinerten Prompt, die Liste "Assumptions", die Liste "Values" und "Taken by default".
5. **Bestätigung.** Eine Karte fragt "Run it?" mit "Yes, run it" an erster Stelle. Nur ein ausdrückliches "Yes, run it" startet die Aufgabe — die Bestätigung wird nie auf einen Standardwert gesetzt.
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

- bis zu 10 Fragen pro Durchlauf, bis zu 5 pro `clarify`-Karte, bis zu 4 explizite Optionen pro Frage;
- bis zu 3 Abnahmerunden, danach entscheidet ein Mensch;
- die Bestätigung wird nie auf einen Standardwert gesetzt.

## Wenn Fragen übersprungen werden

Wenn alle 4 Kriterien bereits abgedeckt sind, gibt es keine Fragen — der Skill fragt sofort die Bestätigung ab und führt dann die Aufgabe aus.
