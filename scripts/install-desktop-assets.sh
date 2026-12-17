#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/minnet.svg" "$destination/share/icons/hicolor/scalable/apps/minnet.svg"
install -Dm644 "$root/data/icons/se.danielnylander.minnet.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.minnet.svg"
install -Dm644 "$root/data/se.danielnylander.minnet.desktop" "$destination/share/applications/se.danielnylander.minnet.desktop"
install -Dm644 "$root/data/minnet.desktop" "$destination/share/applications/minnet.desktop"
