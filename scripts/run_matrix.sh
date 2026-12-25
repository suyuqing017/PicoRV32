#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FLOW_REPO="$ROOT/flow/OpenROAD-flow-scripts"
RESULTS="$ROOT/results"
mkdir -p "$RESULTS"

"$ROOT/scripts/prepare_flow.sh"

CLK_PERIODS="${CLK_PERIODS:-20.0 13.333 10.0 8.0}"
UTILIZATIONS="${UTILIZATIONS:-45 55 65}"

for period in $CLK_PERIODS; do
  for utilization in $UTILIZATIONS; do
    variant="f$(python3 -c 'import sys; print(f"{1000/float(sys.argv[1]):.1f}".replace(".", "p"))' "$period")_u${utilization}"
    echo "=== Running $variant: period=${period} ns utilization=${utilization}% ==="
    CLK_PERIOD_NS="$period" \
      "$FLOW_REPO/flow/util/docker_shell" make \
        DESIGN_CONFIG=./designs/sky130hd/picorv32/config.mk \
        CLK_PERIOD_NS="$period" \
        FLOW_VARIANT="$variant" \
        CORE_UTILIZATION="$utilization" \
        drc lvs gds
  done
done

"$ROOT/scripts/collect_results.py" "$ROOT" "$RESULTS/summary.csv"
