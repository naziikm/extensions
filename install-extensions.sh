#!/usr/bin/env bash
set -euo pipefail

IN_FILE="extensions.txt"
if [ ! -f "$IN_FILE" ]; then
  echo "ERROR: $IN_FILE not found. Run export-extensions.sh on the source machine first." >&2
  exit 1
fi

if ! command -v code >/dev/null 2>&1; then
  echo "ERROR: 'code' CLI not found. Make sure VS Code is installed and 'code' is on PATH." >&2
  exit 1
fi

echo "Installing extensions from $IN_FILE..."
installed=0
while IFS= read -r line || [ -n "$line" ]; do
  # skip empty lines and comments
  [[ -z "$line" ]] && continue
  [[ "$line" =~ ^# ]] && continue
  # strip version if present (publisher.extension@version)
  id=$(printf "%s" "$line" | sed 's/@.*$//')
  echo "Installing $id"
  code --install-extension "$id" || echo "Failed to install $id"
  installed=$((installed+1))
done < "$IN_FILE"

echo "Attempted to install $installed extensions."
