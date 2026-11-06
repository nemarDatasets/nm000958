#!/usr/bin/env bash
# Re-run the BIDS conversion of osf_gkr7h from sourcedata/osf_gkr7h/ (converter commit 90428e4cf8).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/osf_gkr7h/ instead of the campaign path
# (/voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/raw/osf_gkr7h). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id osf_gkr7h --source "$ROOT/sourcedata/osf_gkr7h" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/osf_gkr7h.json" --commit 90428e4cf8
