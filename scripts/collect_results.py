#!/usr/bin/env python3
import csv
import re
import sys
from pathlib import Path

flow = Path(sys.argv[1])
out = Path(sys.argv[2])

rows = []
for report_dir in sorted((flow / "reports" / "sky130hd" / "picorv32").glob("*")):
    variant = report_dir.name
    report = report_dir / "6_finish.rpt"
    if not report.exists():
        continue

    text = report.read_text(errors="replace")
    log_report = flow / "logs" / "sky130hd" / "picorv32" / variant / "6_report.log"
    log_text = log_report.read_text(errors="replace") if log_report.exists() else ""
    def metric(pattern, default=""):
        match = re.search(pattern, text, re.I)
        return match.group(1).strip() if match else default
    def log_metric(pattern, default=""):
        match = re.search(pattern, log_text, re.I)
        return match.group(1).strip() if match else default

    drc_report = report_dir / "6_drc_count.rpt"
    drc = drc_report.read_text(errors="replace").strip() if drc_report.exists() else ""

    lvs_log = flow / "logs" / "sky130hd" / "picorv32" / variant / "6_lvs.log"
    lvs_text = lvs_log.read_text(errors="replace") if lvs_log.exists() else ""
    lvs_match = "match" if "Netlists match" in lvs_text else "not checked"

    rows.append({
        "variant": variant,
        "wns_ns": metric(r"wns\s+max\s+(-?\d+(?:\.\d+)?)"),
        "tns_ns": metric(r"tns\s+max\s+(-?\d+(?:\.\d+)?)"),
        "worst_slack_ns": metric(r"worst\s+slack\s+max\s+(-?\d+(?:\.\d+)?)"),
        "design_area_um2": log_metric(r"Design area (\d+(?:\.\d+)?)"),
        "drc_violations": drc,
        "lvs": lvs_match,
        "report": str(report),
    })

out.parent.mkdir(parents=True, exist_ok=True)
with out.open("w", newline="") as handle:
    writer = csv.DictWriter(
        handle,
        fieldnames=[
            "variant",
            "wns_ns",
            "tns_ns",
            "worst_slack_ns",
            "design_area_um2",
            "drc_violations",
            "lvs",
            "report",
        ],
        lineterminator="\n",
    )
    writer.writeheader()
    writer.writerows(rows)
