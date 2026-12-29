# Filter Helper Plus

Open an inserter beside a chest or belt and pick a filter from the items
it can see. Filter Helper Plus keeps the suggestions from
[Filter Helper](https://mods.factorio.com/mod/FilterHelper) and adds two
shortcuts for setting up several machines in a row.

## What's new in Plus

1. **Recent signals.** Your last 10 distinct selections appear above the
   suggestions, even when you open a different machine. Pick a signal again
   to move it to the front. Each player has a separate history. Item qualities
   count separately. A dimmed signal cannot be used as a filter on this machine.
2. **Set condition.** Copy the most recent signal into the left side of the
   open machine's **Enable if** circuit condition. The button preserves the
   comparison, the number or second signal on the right, and the checkbox.
   It appears after your first selection on machines with a supported condition.

For example, if an inserter is set to `iron plate > 100`, select copper plate
in the panel and click **Set condition**. The result is `copper plate > 100`.
You can also copy a fluid selected on a pump into an inserter's condition.

## Original Filter Helper features

The panel suggests filters based on nearby inventories, belts, recipes and
circuit signals. It works with inserters, splitters, loaders, pumps and
supported containers. Left-click to set a filter and right-click to remove it.
On requester and buffer chests, these clicks adjust requests.

**Installation for Factorio 2.1.** Disable the original Filter Helper before
enabling Plus. The two mods share settings and GUI styles.

## Что добавлено в Plus

1. **Недавние сигналы.** Над подсказками показаны 10 последних разных сигналов
   игрока. История сохраняется при переходе к другому объекту. Повторный
   выбор переносит сигнал в начало. Разные качества предмета учитываются
   отдельно. Недоступные для этого фильтра сигналы затемнены.
2. **Установить условие.** Кнопка подставляет последний выбранный сигнал
   в левую часть условия «Включить, если» логической сети открытого объекта.
   Например, `железная пластина > 100` станет `медная пластина > 100`.
   Знак сравнения, число или второй сигнал и состояние флажка сохраняются.

Как и в оригинале, левая кнопка мыши ставит фильтр, правая снимает.
Перед включением Plus отключите оригинальный Filter Helper.

## Credits and license

This fork is based on [Filter Helper 0.2.31](https://mods.factorio.com/mod/FilterHelper)
by Momo (portal owner Mudscape) and the
[original contributors](https://github.com/MESLewis/FilterHelper).
Plus changes by yuyaryshev. The original thumbnail was adapted with AI assistance
to add the gold plus. The screenshots are from Factorio.

[MIT license and copyright notices](https://github.com/yuyaryshev/factorio_filter_helper_plus/blob/main/LICENSE)
are included in the download.

## Tests

Run `./tests/run.ps1 -Factorio 'path/to/bin/x64/factorio.exe'` in PowerShell.
Add `-Quality` to test quality-specific signals with the Quality DLC.
The script uses a temporary profile and a fresh headless scenario.
