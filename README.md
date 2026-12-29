# Filter Helper Plus

Filter Helper Plus adds a quick filter panel to Factorio 2.1. It builds on
[Filter Helper](https://mods.factorio.com/mod/FilterHelper) by Momo and
[the upstream contributors](https://github.com/MESLewis/FilterHelper).

Left-click a suggestion to set a filter. Right-click to remove it. The panel
keeps your ten most recent selections above the suggestions, even when you
open another entity. Selecting the same signal again moves it to the front.
Different item qualities count separately. Incompatible filters appear dimmed.

**Set condition** copies the latest signal into the left side of the open
entity's **Enable if** circuit condition. For example, selecting copper plate
and pressing the button changes `iron plate > 100` to `copper plate > 100`.
The comparison, right-hand value or signal, and enable checkbox stay as they
were. The button appears after a selection on supported entities.

## Installation

Disable the original Filter Helper before enabling this fork. Both mods use
the same settings and GUI styles. The mod directory must be named
`FilterHelperPlus` or `FilterHelperPlus_0.3.0` with `info.json` at its root.

## Tests

Run `./tests/run.ps1 -Factorio 'path/to/bin/x64/factorio.exe'` in PowerShell.
Add `-Quality` to test quality-specific signals with the Quality DLC.
The script uses a temporary profile and a fresh headless scenario.
