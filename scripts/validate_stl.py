#!/usr/bin/env python3
"""Validate exported ASTRA STL meshes and write a human-readable report."""
from pathlib import Path
import sys

try:
    import trimesh
except ImportError:
    sys.exit("Missing dependency: install it with 'python -m pip install trimesh'.")

ROOT = Path(__file__).resolve().parents[1]
STL_DIR = ROOT / "STL"
REPORT = ROOT / "Documentation" / "Validation_Report.txt"
FINAL_ASSEMBLY = STL_DIR / "astra_v4_premium_nopodium_FINAL.stl"

files = sorted(STL_DIR.glob("*.stl"))
if not FINAL_ASSEMBLY.exists():
    sys.exit(
        "Missing required final assembly export: "
        f"{FINAL_ASSEMBLY.relative_to(ROOT)}. Run scripts/export_stl.sh first."
    )
if not files:
    sys.exit("No STL files found in STL/.")

lines = [
    "ASTRA STL validation report",
    "===========================",
    "Automated mesh checks only; this is not a physical fit or printability certification.",
    "",
]
failures = 0

for path in files:
    try:
        mesh = trimesh.load(path, force="mesh")
        watertight = bool(mesh.is_watertight)
        winding = bool(mesh.is_winding_consistent)
        volume = float(mesh.volume)
        valid_volume = volume > 0
        bounds = [round(float(v), 2) for v in mesh.extents]
        components = len(mesh.split(only_watertight=False))
        passed = watertight and winding and valid_volume
        failures += 0 if passed else 1
        lines.append(
            f"{'PASS' if passed else 'FAIL'} {path.name}\n"
            f"  triangles={len(mesh.faces)} vertices={len(mesh.vertices)} "
            f"components={components}\n"
            f"  watertight={watertight} winding_consistent={winding} "
            f"positive_volume={valid_volume}\n"
            f"  bounds_mm_assumed={bounds} volume={volume:.2f}"
        )
    except Exception as exc:
        failures += 1
        lines.append(f"FAIL {path.name}\n  load_error={type(exc).__name__}: {exc}")

lines.extend([
    "",
    f"Files checked: {len(files)}",
    f"Failures: {failures}",
    "Note: STL files do not encode reliable physical units or assembly hierarchy.",
    "A passing mesh check does not establish fit, strength, motion, wiring, or safe operation.",
])
REPORT.parent.mkdir(parents=True, exist_ok=True)
REPORT.write_text("\n".join(lines) + "\n", encoding="utf-8")
print("\n".join(lines))
sys.exit(1 if failures else 0)
