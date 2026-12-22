#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Usage: ./psl.sh FILENAME.psl" >&2
    exit 1
fi

PSL_DIR="$(cd "$(dirname "$0")" && pwd)"
PSL_FILE="$1"
MAUDE_FILE="${PSL_FILE%.psl}.maude"
MAUDE_BIN="${MAUDE:-maude}"

"${PYTHON:-python3.12}" "$PSL_DIR/psl.py" "$PSL_FILE"
exec "$MAUDE_BIN" "$PSL_DIR/maude-npa.maude" "$MAUDE_FILE"
