# Установка prompt-clarifier по промпту агента

Эта страница написана для ИИ-агента, которого человек попросил установить навык prompt-clarifier. Выполните шаги ниже и расскажите, что вы сделали.

## Запрос человека

Человек говорит примерно так:

> Установи навык prompt-clarifier из <repository or folder path> для Hermes Agent (или Claude Code). Используй папку данных <path>.

Если человек не назвал папку данных, спросите о ней или выберите `<home>/prompt-clarifier-data` и скажите об этом.

## Шаги

1. Найдите файлы навыка: репозиторий (или локальный клон) содержит `prompt-clarifier/SKILL.md` и `install/install.sh` (или `install/install.ps1`).
2. Создайте папку данных, если её нет: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
3. Запустите установщик с папкой данных:

```bash
bash install/install.sh --data "/path/to/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Data "C:\path\to\prompt-clarifier-data"
```

Добавьте `--claude` / `-Claude`, чтобы установить для Claude Code; добавьте `--to <dir>` / `-To <dir>` для собственного корня навыков.

4. Если вы не можете запустить установщик, скопируйте `prompt-clarifier/` в `<HERMES_HOME>/skills/productivity/` (или `~/.claude/skills/`) и замените `[data folder]` в установленном `SKILL.md` на путь к папке данных.
5. Проверьте: выполните `hermes skills list --source local` (должна присутствовать строка `prompt-clarifier | productivity | local | enabled`) или убедитесь, что в установленном `SKILL.md` не осталось `[data folder]`.
6. Расскажите: куда установлен навык, какая папка данных задана, вывод проверки и что для появления навыка нужен новый чат.
