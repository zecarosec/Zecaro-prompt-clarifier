# Установка

prompt-clarifier — это папка текстовых файлов плюс один необязательный Python-скрипт. Установщик копирует её в папку навыков Hermes Agent или Claude Code и подставляет путь к папке данных в `SKILL.md`.

## Что делает установщик

1. Копирует `prompt-clarifier/` в целевую папку навыков.
2. Отодвигает более раннюю копию навыка в `skill-backups/prompt-clarifier.bak-<timestamp>` рядом с папкой skills (вне дерева навыков, которое сканирует Hermes).
3. Заменяет плейсхолдер `[data folder]` в установленном `SKILL.md` на путь, переданный через `--data` / `-Data`.
4. Создаёт структуру папки данных, если её нет: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
5. Печатает строку `hermes skills list`, если `hermes` есть в PATH.

## Требования

- Hermes Agent или Claude Code.
- bash (macOS, Linux, WSL, Git Bash в Windows) или PowerShell 5+ (Windows).
- Python не требуется: установщик использует Python, только если он есть, иначе `sed`.

## Установка с помощью установщика (Hermes)

bash:

```bash
git clone <repository-url> prompt-clarifier-src
cd prompt-clarifier-src
bash install/install.sh --data "/path/to/prompt-clarifier-data"
```

PowerShell:

```powershell
git clone <repository-url> prompt-clarifier-src
cd prompt-clarifier-src
.\install\install.ps1 -Data "C:\path\to\prompt-clarifier-data"
```

Куда устанавливается: `$HERMES_HOME/skills/productivity/prompt-clarifier`. Если `HERMES_HOME` не задан: `~/.hermes` в macOS и Linux, `%LOCALAPPDATA%\hermes` в Windows.

## Установка для Claude Code

bash:

```bash
bash install/install.sh --claude --data "$HOME/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Claude -Data "$HOME\prompt-clarifier-data"
```

Целевая папка — `~/.claude/skills/prompt-clarifier`.

## Параметры установщика

| Флаг (bash) | Флаг (PowerShell) | Значение |
|---|---|---|
| `--data <dir>` | `-Data <dir>` | папка данных; заменяет `[data folder]` в `SKILL.md` |
| `--claude` | `-Claude` | установка для Claude Code (`~/.claude/skills`) |
| `--hermes` | — | установка для Hermes (по умолчанию) |
| `--to <dir>` | `-To <dir>` | установка в собственный корень навыков |
| `-h`, `--help` | — | показать справку |

## Без установщика

Скопируйте папку и замените плейсхолдер вручную:

```bash
mkdir -p "$HERMES_HOME/skills/productivity"
cp -r prompt-clarifier "$HERMES_HOME/skills/productivity/"
sed -i 's|\[data folder\]|/path/to/prompt-clarifier-data|g' \
  "$HERMES_HOME/skills/productivity/prompt-clarifier/SKILL.md"
```

Windows (PowerShell):

```powershell
Copy-Item -Recurse prompt-clarifier "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier"
(Get-Content "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier\SKILL.md" -Raw) `
  -replace '\[data folder\]', 'C:\path\to\prompt-clarifier-data' |
  Set-Content "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier\SKILL.md" -Encoding UTF8 -NoNewline
```

## Папка данных

Папка данных — это место, где навык хранит свои рабочие файлы. Создайте её один раз:

```bash
mkdir -p "/path/to/prompt-clarifier-data/sources/inputs" \
         "/path/to/prompt-clarifier-data/artifacts" \
         "/path/to/prompt-clarifier-data/runs"
touch "/path/to/prompt-clarifier-data/runs/journal.md"
```

- `sources/inputs/` — черновики промптов и входные файлы;
- `artifacts/<YYYY-MM-DD>-<topic>/` — результаты запусков и файлы передачи `prompt.md`;
- `runs/journal.md` — журнал запусков, пополняемый только добавлением в конец.

## Установка по промпту агента

Попросите агента установить навык. Краткая инструкция для агента — [AGENT-INSTALL.md](AGENT-INSTALL.md).

## Проверка

```bash
hermes skills list --source local
```

В списке должна быть строка `prompt-clarifier | productivity | local | enabled`. Затем откройте новый чат и скажите "clarify this prompt: ..." или «уточни задачу: ...».

## Обновление

Запустите установщик заново после получения новой версии: предыдущая копия сохраняется как `skill-backups/prompt-clarifier.bak-<timestamp>`. Папка данных не затрагивается.

## Удаление

```bash
rm -rf "$HERMES_HOME/skills/productivity/prompt-clarifier"
```

Папка данных остаётся.

## Устранение неполадок

- **Навык не появился в списке.** Перезапустите Hermes Desktop (или выполните `/exit` и запустите `hermes` снова), чтобы навык появился в новых чатах.
- **В SKILL.md всё ещё есть `[data folder]`.** Установщик запускали без `--data` / `-Data`; запустите его снова с этим флагом или замените плейсхолдер вручную.
- **`hermes skills list` обрезает длинные имена.** Сравнивайте по префиксу.
