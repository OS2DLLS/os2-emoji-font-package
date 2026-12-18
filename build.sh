#!/bin/sh
# Build the standalone OS/2 emoji font WPI. Python 3 is the only requirement.
set -eu

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
out="$here/build"
stage="$out/stage"
wpi="$out/vacuum-emoji-fonts-1.0.0-os2.wpi"

mkdir -p "$stage"
cp "$here/NotoColorEmoji.ttf" "$stage/NotoColorEmoji.ttf"
cp "$here/NotoSans-Regular.ttf" "$stage/NotoSans-Regular.ttf"
cp "$here/NotoSans-Bold.ttf" "$stage/NotoSans-Bold.ttf"
cp "$here/LICENSE.txt" "$stage/LICENSE.txt"

python3 "$here/make_wpi.py" \
    --output "$wpi" \
    --root "$stage" \
    --script "$here/emoji-fonts.wis" \
    --version 1.0.0 \
    --app-name "OS/2 Emoji Fonts"

file "$wpi"
printf 'WPI built: %s\n' "$wpi"
