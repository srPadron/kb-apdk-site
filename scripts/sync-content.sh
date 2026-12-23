#!/usr/bin/env bash
set -euo pipefail

SRC="${KB_SOURCE:-/Users/alejandrop/garage/repos/kb-apdk/publico/}"
DEST="$(cd "$(dirname "$0")/.." && pwd)/content/"

rsync -a --delete --exclude '.DS_Store' "$SRC" "$DEST"
echo "Contenido sincronizado desde $SRC"
