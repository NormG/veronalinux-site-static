#!/usr/bin/env bash
# update-zip.sh — sync index.html into veronalinux-site.zip
# Usage: ./update-zip.sh
set -euo pipefail
cd "$(dirname "$0")"

ZIP="veronalinux-site.zip"
SRC="index.html"

if [[ ! -f "$ZIP" ]]; then
    echo "ERROR: $ZIP not found" >&2
    exit 1
fi
if [[ ! -f "$SRC" ]]; then
    echo "ERROR: $SRC not found" >&2
    exit 1
fi

# Update (or add) index.html inside the zip
zip -j "$ZIP" "$SRC"

# Verify the zip now contains the current index.html
echo "--- Verifying ---"
unzip -p "$ZIP" index.html | diff - "$SRC" > /dev/null && echo "OK: zip index.html matches working copy" || { echo "ERROR: mismatch after update" >&2; exit 1; }

echo "Done. $ZIP updated."
