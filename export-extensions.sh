#!/usr/bin/env bash
set -euo pipefail

# Exports currently installed VS Code extensions into extensions.txt
OUT_FILE="extensions.txt"
echo "Exporting extensions to $OUT_FILE..."
if ! command -v code >/dev/null 2>&1; then
  echo "ERROR: 'code' CLI not found. Make sure VS Code is installed and 'code' is on PATH." >&2
  exit 1
fi

code --list-extensions --show-versions | sort > "$OUT_FILE"
echo "Done. $(wc -l < "$OUT_FILE") extensions written to $OUT_FILE"
