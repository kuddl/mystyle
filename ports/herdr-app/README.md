# Herdr Desktop App Themes — Axolotl Suite

Custom Themes für die [Herdr Desktop App](https://herdr.dev).

## Installation

Kopiere die Theme-Dateien in den Theme-Ordner der Desktop-App:
```bash
cp ports/herdr-app/*.json ~/.config/herdr-app/themes/
```

Oder aktiviere ein Theme direkt per CLI:
```bash
./bin/axolotl apply herdr-app arcane
# oder
./bin/axolotl apply herdr-app obsidian
# oder
./bin/axolotl apply herdr-app natty
```

Alternativ kannst du das Theme in Herdr per Command Palette (`Cmd+Shift+P`) oder in den Einstellungen (**Settings → Theme**) auswählen.

## Eigenes Layout: `axolotl-herdr-layout`

Ordner `axolotl-herdr-layout/` enthält das eigene Herdr-Layout (vormals `estro-with-skillshare`) und die Mods, die es benötigt:

- `layouts/axolotl-herdr-layout.json`: das Layout
- `mods/`: `better-changes`, `better-files`, `better-sidebar`, `better-tabs`, `branch-issue`, `branch-pr`, `skillshare`, `workspace-chrome`, `workspace-status`

Nicht enthalten sind `gpui-kit.d.ts`, `jsconfig.json` und `state/` (werden von Herdr neu erzeugt). Das Linear-Binary `branch-issue/bin/herdr-linear` ist bewusst entfernt: `branch-issue` nutzt standardmässig GitHub (`provider: "github"`). Für Linear müsste das Binary wieder nach `mods/branch-issue/bin/` gelegt werden.

Installation (sichert nichts, überschreibt gleichnamige Dateien):
```bash
./ports/herdr-app/axolotl-herdr-layout/install.sh
herdr-app do layout.switch '{"name":"axolotl-herdr-layout"}'
```

Änderungen am laufenden Layout in `~/.config/herdr-app/layouts/axolotl-herdr-layout.json` zurück ins Repo kopieren, dann committen.

## Hinweis für Agenten

Bei jeder Anpassung an der Herdr-App zuerst `~/.config/herdr-app/AGENTS.md` lesen (und `AGENTS.local.md`, falls vorhanden). Die Datei beschreibt das Dateiformat, die Layouts und die Sicherheitsregeln.
