#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FLOW_REPO="$ROOT/flow/OpenROAD-flow-scripts"
ORFS_COMMIT="f18d8364c46bb0ae678444d3eb4195a6b0f81ba2"

if [[ -d "$FLOW_REPO/.git" ]]; then
  current="$(git -C "$FLOW_REPO" rev-parse HEAD)"
  if [[ "$current" != "$ORFS_COMMIT" ]]; then
    echo "ORFS checkout is at $current; expected $ORFS_COMMIT" >&2
    exit 1
  fi
  exit 0
fi

mkdir -p "$(dirname "$FLOW_REPO")"
git clone --no-checkout https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts.git "$FLOW_REPO"
git -C "$FLOW_REPO" fetch --depth 1 origin "$ORFS_COMMIT"
git -C "$FLOW_REPO" checkout --detach "$ORFS_COMMIT"
