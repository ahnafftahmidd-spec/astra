
```text
          ___                             .-.     
         (   )                           /    \   
  .---.   | | .-.    ___ .-.     .---.   | .`. ;  
 / .-, \  | |/   \  (   )   \   / .-, \  | |(___) 
(__) ; |  |  .-. .   |  .-. .  (__) ; |  | |_     
  .'`  |  | |  | |   | |  | |    .'`  | (   __)   
 / .'| |  | |  | |   | |  | |   / .'| |  | |      
| /  | |  | |  | |   | |  | |  | /  | |  | |      
; |  ; |  | |  | |   | |  | |  ; |  ; |  | |      
' `-'  |  | |  | |   | |  | |  ' `-'  |  | |      
`.__.'_. (___)(___) (___)(___) `.__.'_. (___)
```
# ASTRA - Autonomous Space Power System (tabletop demonstrator)

CubeSat-inspired bus with two manually folding 4-panel solar wings, modular electronics trays,
and an optional tilt tracking head. Parametric OpenSCAD source, FDM-printable parts.


## Layout
- `CAD/astra_v4_stepA.scad` - panel frame, hinge, 4-panel wing chain (base module)
- `CAD/astra_v4_full.scad` - bus, trays, wings, tracking head (includes stepA)
- `CAD/astra_v4_premium.scad` - aesthetic skin + podium + tracking head (includes full)
- `CAD/astra_v4_premium_nopodium.scad` - bus only, flat on table, `stowed = true/false` switch
- `scripts/export_stl.sh` - exports every printable part; `scripts/validate_stl.py` - mesh checks
- `Documentation/` - BOM, fasteners, print settings, assembly guide, open issues
- `STL/`, `Renders/` - generated output (empty until you run the scripts)

## Quick start
1. Install OpenSCAD (2021.01+). Open `CAD/astra_v4_premium_nopodium.scad`.
2. Set `stowed = true;` or `false;`, press F5.
3. Measure your real panel thickness and boards; edit `panel_t`, `elec`, servo values (`sv_*`).
4. Print `hinge_test` first and tune `move_clear` / `knuckle_gap`.
5. `bash scripts/export_stl.sh` then `python3 scripts/validate_stl.py` (needs `pip install trimesh`).

## Key design rules
- MG996R servos are for tracking only; wings fold manually.
- Elevation axis runs along X (wing span) so tilting does not drop the wing tips.
- Hinges: alternating axis side gives accordion stacking; M3 pin through printed knuckles.
- Dimensions marked ASSUMED are not verified against your hardware.

## AI Usage Disclosure

AI tools assisted with research, CAD development and design iterations, website/3D viewer development, debugging, and documentation. I defined ASTRA's goals and requirements, directed the iterations, made project and component decisions, and am responsible for reviewing and verifying the final work. AI-assisted outputs are not assumed to be correct and must be checked against the actual hardware and project requirements.

See [AI_DISCLOSURE.md](AI_DISCLOSURE.md) for the full disclosure.
