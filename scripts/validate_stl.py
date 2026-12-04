#!/usr/bin/env python3
"""Check every STL in ../STL for watertight / consistent winding; write Documentation/Validation_Report.txt"""
import glob, os, sys
try:
    import trimesh
except ImportError:
    sys.exit("pip install trimesh")
root = os.path.join(os.path.dirname(__file__), "..")
lines, bad = [], 0
for f in sorted(glob.glob(os.path.join(root, "STL", "*.stl"))):
    m = trimesh.load(f, force="mesh")
    ok = m.is_watertight and m.is_winding_consistent and m.volume > 0
    bad += 0 if ok else 1
    lines.append(f"{'PASS' if ok else 'FAIL'}  {os.path.basename(f):22s} watertight={m.is_watertight} "
                 f"winding={m.is_winding_consistent} vol={m.volume:.0f}mm3 bbox={m.extents.round(1).tolist()}")
open(os.path.join(root, "Documentation", "Validation_Report.txt"), "w").write("\n".join(lines) + "\n")
print("\n".join(lines)); sys.exit(1 if bad else 0)
