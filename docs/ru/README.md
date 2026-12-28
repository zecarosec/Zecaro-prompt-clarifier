# prompt-clarifier

**Навык для Hermes Agent и Claude Code, который проверяет черновик промпта до того, как агент начнёт его выполнять.**
Он проверяет промпт по 4 критериям (однозначность, полнота, входные данные, ожидаемый результат), задаёт уточняющие вопросы в виде нативных карточек `clarify`, собирает уточнённый промпт с явно указанными допущениями и — после явного подтверждения — выполняет задачу и передаёт результат на независимую приёмку.

[English](../../README.md) · [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Что он делает

1. **Проверяет** черновик промпта по 4 критериям и разделяет, что уже сказано, что выводимо из файлов, а что является реальным пробелом.
2. **Спрашивает** только о пробелах: одна карточка `clarify` содержит 1–5 вопросов, до 10 за запуск; каждый вопрос — это полное предложение, строка "Why I ask", строка "If otherwise" и до 4 вариантов, где рекомендуемый идёт первым. Пропущенный вопрос получает рекомендуемый вариант и попадает в список принятых по умолчанию.
3. **Собирает** уточнённый промпт с блоком "Assumptions" (допущения), списком "Values" (значения), где у каждого числа есть источник, и умолчаниями, принятыми по тайм-ауту.
4. **Подтверждает** одной карточкой `clarify` ("Run it?" — задачу запускает только явное "Yes, run it").
5. **Выполняет** задачу и передаёт результат отдельному агенту-приёмщику (до 3 раундов доработки).

## Требования

- Hermes Agent или Claude Code;
- отдельные агенты для анализа, повторной проверки и приёмки (в Hermes — `delegate_task`, подагенты Claude Code) — без них навык всё равно работает и указывает в выводе "analysis not delegated";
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

Или попросите агента: "Установи навык prompt-clarifier из этого репозитория по docs/AGENT-INSTALL.md."

Подробности, флаги, ручная установка, обновление и удаление: [docs/INSTALL.md](INSTALL.md).

## Документация

| Документ | Что описывает |
|---|---|
| [docs/INSTALL.md](INSTALL.md) | установка, флаги, папка данных, обновление, удаление |
| [docs/USAGE.md](USAGE.md) | как вызвать навык и что вы получите |
| [docs/HOW-IT-WORKS.md](HOW-IT-WORKS.md) | 9 этапов, отдельные агенты, правила, приёмка, журнал |
| [docs/AGENT-INSTALL.md](AGENT-INSTALL.md) | короткий маршрут для агента, устанавливающего навык по промпту |

Переводы: [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Структура репозитория

```text
prompt-clarifier/   the skill: SKILL.md, references/, templates/, scripts/
install/            install.sh and install.ps1
docs/               documentation (English source plus ru, de, fr, es, it)
```

## Лицензия

[Apache License 2.0](../../LICENSE) — см. также [NOTICE](../../NOTICE) и [THIRD-PARTY-NOTICES.md](../../THIRD-PARTY-NOTICES.md).
