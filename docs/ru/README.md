# Zecaro Prompt Clarifier

**Zecaro prompt clarifier — навык для агентов-программистов — Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI, Antigravity и других harness со стандартом Agent Skills, — который проверяет черновик промпта до того, как агент начнёт его выполнять.**
Он проверяет промпт по 4 критериям (однозначность, полнота, входные данные, ожидаемый результат), задаёт уточняющие вопросы через ask-инструмент harness (`clarify` в Hermes, `AskUserQuestion` в Claude Code и ZCode, `request_user_input` в Codex, `ask_user_question` в DeepSeek Harness, `question` в OpenCode, `ask_user` в OpenClaw, Copilot CLI и Gemini CLI, текстовый блок, если в harness его нет), собирает уточнённый промпт с явно указанными допущениями и — после явного подтверждения — выполняет задачу и передаёт результат на независимую приёмку.

[English](../../README.md) · [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Что он делает

1. **Проверяет** черновик промпта по 4 критериям и разделяет, что уже сказано, что выводимо из файлов, а что является реальным пробелом.
2. **Спрашивает** только о пробелах: одна карточка ask-инструмента содержит 1–5 вопросов (лимиты по harness: Hermes 5, Claude Code и ZCode 4, Codex и OpenClaw 3), до 10 за запуск; каждый вопрос — это полное предложение, строка "Why I ask", строка "If otherwise" и до 4 вариантов, где рекомендуемый идёт первым. Пропущенный вопрос получает рекомендуемый вариант и попадает в список принятых по умолчанию.
3. **Собирает** уточнённый промпт с блоком "Assumptions" (допущения), списком "Values" (значения), где у каждого числа есть источник, и умолчаниями, принятыми по тайм-ауту.
4. **Подтверждает** одной карточкой ask-инструмента ("Run it?" — задачу запускает только явное "Yes, run it").
5. **Выполняет** задачу и передаёт результат отдельному агенту-приёмщику (до 3 раундов доработки).

## Требования

- Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI, Antigravity или другой harness, читающий `SKILL.md` из `.agents/skills` (порты каждого harness: [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md));
- отдельные агенты для анализа, повторной проверки и приёмки (Hermes — `delegate_task`; Codex — `spawn_agent`; DeepSeek Harness — `subagent`; OpenCode — `subagent`; OpenClaw — `sessions_spawn`; подагенты Claude Code, ZCode, Cursor и Copilot CLI) — без них навык всё равно работает и указывает в выводе "analysis not delegated";
- Python 3.8+ — необязательно, только для вспомогательного скрипта дат `scripts/calendar.py`.

## Установка

Из командной строки (bash — macOS, Linux, WSL, Git Bash):

```bash
bash install/install.sh --data "$HOME/prompt-clarifier-data"
```

PowerShell (Windows):

```powershell
.\install\install.ps1 -Data "$HOME\prompt-clarifier-data"
```

Для других harness добавьте флаг цели: `--claude` (Claude Code), `--agents` (универсальный корень `~/.agents/skills`, который читают Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw со стандартной папкой состояния, Gemini CLI, Copilot CLI, Antigravity и Kilo Code), `--codex`, `--dsh`, `--zcode`, `--opencode`, `--openclaw`, `--cursor`, `--copilot`, `--gemini`, `--antigravity`; PowerShell: `-Claude`, `-Agents`, `-Codex`, `-Dsh`, `-Zcode`, `-Opencode`, `-Openclaw`, `-Cursor`, `-Copilot`, `-Gemini`, `-Antigravity`. Таблица флагов — в [docs/INSTALL.md](INSTALL.md).

Или попросите агента: "Установи навык Zecaro prompt clarifier из этого репозитория по docs/AGENT-INSTALL.md."

Подробности, флаги, ручная установка, обновление и удаление: [docs/INSTALL.md](INSTALL.md).

## Документация

| Документ | Что описывает |
|---|---|
| [docs/INSTALL.md](INSTALL.md) | установка, флаги, папка данных, обновление, удаление |
| [docs/USAGE.md](USAGE.md) | как вызвать навык и что вы получите |
| [docs/HOW-IT-WORKS.md](HOW-IT-WORKS.md) | 9 этапов, отдельные агенты, правила, приёмка, журнал |
| [docs/AGENT-INSTALL.md](AGENT-INSTALL.md) | короткий маршрут для агента, устанавливающего навык по промпту |
| [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md) | порты harness: ask-инструменты, делегирование, отображение результатов, лимиты, папки установки |

Переводы: [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Структура репозитория

```text
prompt-clarifier/   the skill: SKILL.md, references/, templates/, scripts/
install/            install.sh and install.ps1
docs/               documentation (English source plus ru, de, fr, es, it)
```

## Лицензия

[Apache License 2.0](../../LICENSE) — см. также [NOTICE](../../NOTICE) и [THIRD-PARTY-NOTICES.md](../../THIRD-PARTY-NOTICES.md).
