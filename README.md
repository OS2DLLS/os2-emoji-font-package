# OS/2 emoji font package

Standalone WarpIN (WPI) installer that puts an emoji-capable TrueType font
into `C:\PSFONTS`, the directory scanned by Qt's OS/2 FreeType font database.
OS/2 system fonts have no emoji glyphs, so emoji and Unicode symbols otherwise
appear as empty boxes in all Qt applications.

This package installs two font families into `C:\PSFONTS`:

- `NotoSans-Regular.ttf`, `NotoSans-Bold.ttf` – sans-serif UI font ("Noto Sans"),
  the same look Linux gets through fontconfig.
- `NotoColorEmoji.ttf` – emoji/symbol glyphs.

Vacuum also ships application-local copies of the same files, so it works
even when this package is not installed.

## Contents

- `NotoColorEmoji.ttf` – Noto Color Emoji, Copyright 2022 Google Inc.,
  licensed under the SIL Open Font License 1.1:
  https://openfontlicense.org/open-font-license-official-text/
- `LICENSE.txt` – license notice, installed alongside the font
- `emoji-fonts.wis` – WarpIN installation script (ASCII, CRLF)
- `make_wpi.py` – dependency-free WPI writer from the Vacuum OS/2 tooling
- `build.sh` – stages the files and builds `vacuum-emoji-fonts-1.0.0-os2.wpi`

## Build

    ./build.sh

Requirements: Python 3 only. The result is written to
`build/vacuum-emoji-fonts-1.0.0-os2.wpi`.

## Install

Run the generated WPI with WarpIN. It installs the font into `C:\PSFONTS`
and is automatically selected. Restart Qt applications after installing so
their font database picks up the new font.

Note: Noto Color Emoji uses CBDT color glyphs. Rendering depends on the Qt
build's FreeType capabilities; on builds without color-font support use a
monochrome emoji font instead and replace `NotoColorEmoji.ttf` before building.

Installing the fonts does not change Qt's default UI font on OS/2: applications
still resolve "System Proportional" unless they explicitly select "Noto Sans"
(e.g. `QApplication::setFont()` / `QFontDatabase::addApplicationFont()`).
