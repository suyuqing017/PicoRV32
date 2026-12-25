# PicoRV32

## SKY130HD OpenROAD flow

This project runs the PicoRV32 RTL through synthesis and full physical implementation with OpenROAD-flow-scripts and the SkyWater SKY130HD process. The ORFS checkout and transient reports are ignored; `scripts/prepare_flow.sh` fetches the exact documented revision.

## Revisions

- PicoRV32: `ef203c2b0a3fb793280f5114941416c425c5b461`
- OpenROAD-flow-scripts: `f18d8364c46bb0ae678444d3eb4195a6b0f81ba2`
- Docker image: `openroad/orfs:latest`
- Baseline tool report: OpenROAD `26Q4-4490-g51b519df38`

## Baseline

The 50 MHz / 45% utilization baseline completed through:

- synthesis
- floorplan and power distribution network
- placement
- clock-tree synthesis
- global and detailed routing
- fill insertion
- GDS
- KLayout DRC
- KLayout LVS

Baseline extracted metrics:

| Metric | Result |
|---|---:|
| WNS | 0.00 ns |
| TNS | 0.00 ns |
| Worst slack | 11.21 ns |
| Core clock minimum period | 6.35 ns |
| Core clock fmax | 157.39 MHz |
| Final design area | 94,862 um^2 |
| Final utilization | 51% |
| Clock skew | 0.06 ns |
| VDD worst IR drop | 0.106 mV |
| VSS worst IR drop | 0.124 mV |
| KLayout DRC violations | 0 |
| LVS | match |

## Reproducibility

Run the convergence matrix:

```bash
scripts/run_matrix.sh
```

Defaults:

```text
clock periods: 20.0, 13.333, 10.0, 8.0 ns
core utilization: 45, 55, 65%
```

Override the matrix:

```bash
CLK_PERIODS="13.333 10.0 8.0" \
UTILIZATIONS="45 55 65" \
scripts/run_matrix.sh
```

Key files:

- RTL: `designs/src/picorv32/picorv32.v`
- ORFS design config: `designs/sky130hd/picorv32/config.mk`
- Timing constraints: `designs/sky130hd/picorv32/constraint.sdc`
- Baseline GDS: `results/picorv32_sky130hd.gds`
- Metrics: `results/summary.csv`
- Generated results and reports: `results/`, `reports/`, and `logs/`
