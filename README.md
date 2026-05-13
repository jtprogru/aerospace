# AeroSpace config

Личная конфигурация [AeroSpace](https://nikitabobko.github.io/AeroSpace/) — тайлинг-менеджера окон для macOS. Один файл — `aerospace.toml`. Рассчитано на ноутбук без внешних мониторов, запуск руками (`start-at-login = false`).

## Запуск

```sh
open -a AeroSpace
# применить изменения в конфиге без перезапуска приложения:
aerospace reload-config
# либо из самого AeroSpace: alt-shift-;  затем  esc  (service mode → reload-config)
```

## Workspace по приложениям

Переключение — `alt-<буква/цифра>`, перенос текущего окна — `cmd-ctrl-alt-shift-<буква/цифра>`.

| Workspace | Приложение                       | Автораспределение |
|-----------|----------------------------------|-------------------|
| `1`       | основное рабочее пространство    | —                 |
| `2`       | LM Studio                        | ✓                 |
| `3`–`8`   | свободные                        | —                 |
| `9`       | Mail (Apple Mail)                | ✓                 |
| `A`       | общий «shared» workspace         | —                 |
| `B`       | Safari                           | ✓                 |
| `C`       | Telegram                         | ✓                 |
| `E`       | Finder                           | ✓                 |
| `F`       | Calendar (Календарь)             | ✓                 |
| `M`       | Mattermost                       | —                 |
| `O`       | Obsidian                         | ✓                 |
| `R`       | Reminders                        | —                 |
| `T`       | Ghostty                          | ✓                 |
| `Z`       | звонки (KTalk / Zoom)            | —                 |

## Layout

- По умолчанию — `tiles`. Окна делят экран автоматически.
- `alt-/` — переключить текущий workspace в горизонтальные/вертикальные плитки.
- `alt-,` — переключить в `accordion` (стопка с растягиванием фокусного окна).

## Floating

Эти приложения открываются плавающим окном поверх плиток:

- System Settings (`com.apple.systempreferences`)
- Calculator (`com.apple.calculator`)
- Stickies (`com.apple.Stickies`)
- Safari Picture-in-Picture (по подстроке заголовка окна)

## Keybindings

### Main mode

| Сочетание | Действие |
|-----------|----------|
| `alt-h/j/k/l`               | фокус влево/вниз/вверх/вправо |
| `alt-shift-h/j/k/l`         | переместить окно |
| `alt-shift-minus / equal`   | уменьшить / увеличить окно (`resize smart ±50`) |
| `alt-/`                     | layout `tiles` |
| `alt-,`                     | layout `accordion` |
| `alt-<буква/цифра>`         | переключить workspace |
| `cmd-ctrl-alt-shift-<…>`    | переместить окно в workspace |
| `alt-tab`                   | переключиться на предыдущий workspace |
| `alt-shift-tab`             | переместить workspace на следующий монитор |
| `alt-shift-;`               | войти в `service` mode |

### Service mode (`alt-shift-;`)

| Клавиша | Действие |
|---------|----------|
| `esc`         | `reload-config` + выход в main |
| `r`           | `flatten-workspace-tree` (сбросить layout) |
| `f`           | toggle floating ↔ tiling |
| `backspace`   | закрыть все окна, кроме текущего |
| `alt-shift-h/j/k/l` | `join-with` в нужную сторону |

## Gaps

`5px` между окнами и до краёв экрана со всех сторон. Меняется в секции `[gaps]` файла `aerospace.toml`.

## Проверка после правки конфига

1. `python3 -c "import tomllib; tomllib.load(open('aerospace.toml','rb'))"` — синтаксис TOML.
2. `aerospace reload-config` — применение в работающем AeroSpace; ошибки парсинга печатает с номером строки.
3. Открыть Telegram / Mail / Finder — окна должны улетать в `C` / `9` / `E`.
4. Запустить Calculator или System Settings — окно плавающее.
5. В Safari включить Picture-in-Picture — PiP-окно плавающее, основное окно Safari остаётся в `B`.
