#!/usr/bin/env python3
"""
Manual topology comparison between the schematic SPICE and the layout-extracted SPICE.
This is a fallback because the bundled netgen-1.5.305 in the Nix shell is missing
tclnetgen.so and therefore cannot perform real LVS.

Compares:
  - Device counts by type (nfet/pfet)
  - Per-device W/L sizing
  - Connectivity sketch
"""
from __future__ import annotations

import re
import sys
from collections import Counter
from pathlib import Path

DEVICE_RE = re.compile(
    r"^X\S+\s+(?P<nodes>\S+\s+\S+\s+\S+\s+\S+)\s+(?P<model>\S+)(?P<rest>.*)$",
    re.IGNORECASE,
)
WL_RE = re.compile(r"\b([wl])\s*=\s*([\d.+\-eE]+)", re.IGNORECASE)


def _parse(spice: Path) -> list[dict]:
    devices: list[dict] = []
    text = spice.read_text()
    # Join SPICE continuation lines.
    joined: list[str] = []
    for line in text.splitlines():
        if line.startswith("+") and joined:
            joined[-1] += " " + line[1:].strip()
        else:
            joined.append(line)

    for line in joined:
        m = DEVICE_RE.match(line.strip())
        if not m:
            continue
        nodes = m.group("nodes").split()
        model = m.group("model")
        rest = m.group("rest")
        kind = "nfet" if "nfet" in model.lower() else "pfet" if "pfet" in model.lower() else "?"
        wl = {k.lower(): float(v) for k, v in WL_RE.findall(rest)}
        devices.append(
            {
                "drain": nodes[0],
                "gate": nodes[1],
                "source": nodes[2],
                "body": nodes[3],
                "model": model,
                "kind": kind,
                "w": wl.get("w"),
                "l": wl.get("l"),
            }
        )
    return devices


def _summarize(label: str, devs: list[dict]) -> None:
    print(f"\n=== {label} ({len(devs)} devices) ===")
    counts: Counter[tuple] = Counter()
    for d in devs:
        counts[(d["kind"], d["w"], d["l"])] += 1
    for (kind, w, l), n in sorted(counts.items()):
        print(f"  {n}x {kind:4s} W={w} L={l}")
    nodes: Counter[str] = Counter()
    for d in devs:
        for n in (d["drain"], d["gate"], d["source"], d["body"]):
            nodes[n] += 1
    print("  Node use counts:")
    for node, n in sorted(nodes.items(), key=lambda x: -x[1]):
        print(f"    {node:30s} appears {n}x")


def main() -> int:
    sch = Path(sys.argv[1] if len(sys.argv) > 1 else "../schematic/spice/bootcamp_opamp.spice")
    lay = Path(sys.argv[2] if len(sys.argv) > 2 else "./magic/bootcamp_opamp.spice")
    if not sch.exists():
        print(f"missing schematic netlist: {sch}", file=sys.stderr)
        return 1
    if not lay.exists():
        print(f"missing layout netlist: {lay}", file=sys.stderr)
        return 1
    sch_devs = _parse(sch)
    lay_devs = _parse(lay)
    _summarize(f"SCHEMATIC ({sch})", sch_devs)
    _summarize(f"LAYOUT    ({lay})", lay_devs)

    print("\n=== Device-count check ===")
    sch_kinds = Counter(d["kind"] for d in sch_devs)
    lay_kinds = Counter(d["kind"] for d in lay_devs)
    if sch_kinds == lay_kinds:
        print(f"  PASS: same device-kind counts ({dict(sch_kinds)})")
    else:
        print(f"  FAIL: schematic={dict(sch_kinds)} layout={dict(lay_kinds)}")

    print("\n=== Sizing check (W,L per kind) ===")
    sch_sizes = Counter((d["kind"], d["w"], d["l"]) for d in sch_devs)
    lay_sizes = Counter((d["kind"], d["w"], d["l"]) for d in lay_devs)
    if sch_sizes == lay_sizes:
        print("  PASS: identical (kind,W,L) multisets")
    else:
        print("  FAIL: sizes differ")
        only_sch = sch_sizes - lay_sizes
        only_lay = lay_sizes - sch_sizes
        if only_sch:
            print(f"    only in schematic: {dict(only_sch)}")
        if only_lay:
            print(f"    only in layout:    {dict(only_lay)}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
