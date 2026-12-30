# Установка Zecaro Prompt Clarifier по промпту агента

Эта страница написана для ИИ-агента, которого человек попросил установить навык Zecaro prompt clarifier. Выполните шаги ниже и расскажите, что вы сделали.

## Запрос человека

Человек говорит примерно так:

> Установи навык Zecaro prompt clarifier из <repository or folder path> для <harness: Hermes Agent / Claude Code / Codex CLI / DeepSeek Harness / ZCode / OpenCode / ...>. Используй папку данных <path>.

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

Добавьте флаг цели harness: `--claude` / `-Claude` (Claude Code), `--agents` / `-Agents` (универсальный корень `~/.agents/skills`, который читают Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw со стандартной папкой состояния, Gemini CLI, Copilot CLI, Antigravity и Kilo Code), `--codex` / `-Codex`, `--dsh` / `-Dsh`, `--zcode` / `-Zcode`, `--opencode` / `-Opencode`, `--openclaw` / `-Openclaw`, `--cursor` / `-Cursor`, `--copilot` / `-Copilot`, `--gemini` / `-Gemini`, `--antigravity` / `-Antigravity`; `--hermes` / `-Hermes` — по умолчанию. Добавьте `--to <dir>` / `-To <dir>` для собственного корня навыков.

4. Если вы не можете запустить установщик, скопируйте `prompt-clarifier/` в корень навыков нужного harness (`<HERMES_HOME>/skills/productivity/`, `~/.claude/skills/`, `~/.agents/skills/` или папку из таблицы целей в [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md)) и замените `[data folder]` в установленном `SKILL.md` на путь к папке данных.
5. Проверьте: для Hermes выполните `hermes skills list --source local` (должна присутствовать строка `prompt-clarifier | productivity | local | enabled`); для любого harness убедитесь, что в установленном `SKILL.md` не осталось `[data folder]` и что навык виден в harness (Claude Code — `/prompt-clarifier`; Codex — `/skills`; ZCode и OpenCode — меню `/`; OpenClaw — `/prompt-clarifier` или `/skill prompt-clarifier`).
6. Расскажите: куда установлен навык, какая папка данных задана, вывод проверки и что для появления навыка нужен новый чат или сессия.
