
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

## Project overview

ASTRA is a CubeSat-inspired tabletop demonstrator exploring a compact spacecraft bus, manually folding solar wings, modular electronics trays, and an optional tracking head. This repository contains the parametric OpenSCAD design and an exported assembly mesh. It is a design-stage project; the presence of CAD/STL files does not mean the mechanism or electronics have been physically validated.

## Preview and project files

- **Interactive 3D viewer:** [Open ASTRA CAD Studio](https://ahnafftahmidd-spec.github.io/astra/)
- **Main assembly mesh:** [STL/astra_v4_premium_nopodium.stl](STL/astra_v4_premium_nopodium.stl)
- **Editable CAD source:** [CAD/](CAD/)
- **Assembly guide:** [Documentation/Assembly_Guide.md](Documentation/Assembly_Guide.md)
- **Print settings:** [Documentation/Print_Settings.md](Documentation/Print_Settings.md)
- **Bill of Materials:** [Documentation/BOM.csv](Documentation/BOM.csv)
- **Hardware architecture status:** [Documentation/Hardware_Architecture.md](Documentation/Hardware_Architecture.md)
- **Known limitations and open issues:** [Documentation/Open_Issues.md](Documentation/Open_Issues.md)
- **Submission readiness checklist:** [SUBMISSION_READINESS.md](SUBMISSION_READINESS.md)
- **Media/evidence checklist:** [Documentation/Media_Checklist.md](Documentation/Media_Checklist.md)
- **AI use disclosure:** [AI_DISCLOSURE.md](AI_DISCLOSURE.md)

## How to inspect the CAD

1. Install OpenSCAD.
2. Clone or download this repository.
3. Open `CAD/astra_v4_premium_nopodium.scad` in OpenSCAD. Keep the other CAD source files in the same `CAD/` folder so its includes resolve.
4. Review the parameter comments and inspect the design. The source currently documents itself as untested by the author; compile and validate it before fabrication.
5. The committed STL is an exported assembly preview. It is not a substitute for the editable source or individual part exports.

## Electronics and BOM

The BOM records the creator-provided shopping cart and its listed prices. Ownership status is marked **Not confirmed** because the cart alone does not establish which items have already been purchased. Prices may change and shipping is excluded. The hardware architecture document labels proposed roles as provisional; final wiring, power distribution, battery selection, and firmware must be verified and documented.

## Design validation status

This is a design-stage submission candidate, not a verified or completed physical build. Known assumptions and unfinished checks are listed in [Documentation/Open_Issues.md](Documentation/Open_Issues.md). The repository currently has no custom PCB source project or Gerbers, and the renders folder needs genuine screenshots/renders. See [SUBMISSION_READINESS.md](SUBMISSION_READINESS.md) before submitting.

## Screenshots and renders

Add genuine project images to `Renders/` and embed them here once available. Label each image accurately as a CAD render, schematic/wiring diagram, PCB view, or physical prototype photograph. Do not present a CAD render as a photograph of a built device.
