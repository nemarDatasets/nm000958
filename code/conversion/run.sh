#!/usr/bin/env bash
# Usage: bash code/conversion/run.sh SOURCE_DIRECTORY OUTPUT_DIRECTORY [PRIVATE_WORK_DIRECTORY]
set -euo pipefail
umask 077
SOURCE=$(realpath "$1")
OUT=$(realpath -m "$2")
WORK=$(realpath -m "${3:-$(mktemp -d)}")
HERE=$(cd "$(dirname "$0")" && pwd)
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id osf_gkr7h --source "$SOURCE" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/osf_gkr7h.json" --commit 90428e4cf8
