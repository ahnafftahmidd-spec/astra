# ASTRA

ASTRA is a CubeSat-inspired tabletop demonstrator concept. The design combines a central spacecraft-style bus, two folding solar-panel wings, internal electronics trays, and a camera / tracking-head concept. The CAD is authored in OpenSCAD.

**Project status:** design-stage CAD prototype. The current repository contains editable source and a browser-based STL viewer. The physical assembly, electronics integration, folding clearances, and print fit have not yet been independently verified.

## Project links

- **CAD Studio:** [Open ASTRA CAD Studio](https://ahnafftahmidd-spec.github.io/astra/)
- **Source repository:** [GitHub](https://github.com/ahnafftahmidd-spec/astra)
- **Issues:** [Report a problem](https://github.com/ahnafftahmidd-spec/astra/issues)

## Repository map

| Path | Contents |
|---|---|
| `CAD/` | OpenSCAD source files and assembly variants |
| `STL/` | STL exports and final assembly export |
| `Documentation/BOM.csv` | Planned components and shopping-cart prices |
| `Documentation/Fastener_Schedule.csv` | Planned fasteners |
| `Documentation/Assembly_Guide.md` | Current assembly sequence and caveats |
| `Documentation/Print_Settings.md` | Starting print settings; not yet print-qualified |
| `Documentation/Hardware_Architecture.md` | Planned electronics architecture |
| `Documentation/Open_Issues.md` | Known unresolved design and verification items |
| `Documentation/Media_Checklist.md` | Required project imagery |
| `SUBMISSION_READINESS.md` | Submission checklist and verification status |
| `AI_DISCLOSURE.md` | AI-use disclosure |

## CAD and model files

The preferred no-podium assembly source is:

`CAD/astra_v4_premium_nopodium.scad`

It includes the supporting CAD files, so keep the files in `CAD/` together when opening it in OpenSCAD.

The previous committed assembly export is:

`STL/astra_v4_premium_nopodium.stl`

A newer candidate STL was checked outside the repository. Its measured bounds are **1310 × 180.7 × 201 mm**, with 28,250 triangles. It is watertight and has consistent face winding. The candidate still needs to be committed at:

`STL/astra_v4_premium_nopodium_FINAL.stl`

Until that exact file appears in the repository, do not assume the newest candidate is available to reviewers from GitHub.

### Open the model in ASTRA CAD Studio

1. Open [ASTRA CAD Studio](https://ahnafftahmidd-spec.github.io/astra/).
2. Choose **Open STL**.
3. Select the assembly STL from the `STL/` directory.
4. Use the camera presets, fit-to-view, mesh statistics, and capture-view controls.

The viewer loads the selected local STL in the browser. STL does not preserve assembly hierarchy or reliably encode units; dimensions shown by the viewer are in the STL's numeric units, assumed to be millimetres for this project.

## Build and validate

Install OpenSCAD and Python 3, then install the validation dependency:

```bash
python -m pip install trimesh
```

On Linux or macOS, export the printable parts and no-podium assembly with:

```bash
bash scripts/export_stl.sh
python3 scripts/validate_stl.py
```

The GitHub Actions workflow runs the same export and mesh-validation process on pushes and pull requests. Generated STL files and the validation report are also uploaded as a workflow artifact.

A passing mesh check confirms basic mesh properties only. It does **not** prove that parts fit, hinges move freely, fasteners align, electronics fit, or the model is safe and reliable to print.

## Design notes and limitations

- The solar wings are intended to fold by hand.
- The MG996R servos are intended for the tracking mechanism, not for folding the wings.
- The hinge concept uses printed knuckles and 3 mm pins.
- Several board envelopes and mounting clearances are still assumptions.
- The lock-bar mounting holes, tray retention, and some USB / cable clearances remain unresolved.
- The electronics architecture is a plan, not a completed wiring diagram or tested system.
- The BOM reflects a shopping cart. Ownership is not confirmed, prices may change, and shipping or missing hardware may not be included.
- There is no custom PCB or completed firmware in this repository.
- No completed physical prototype or independent fit test is claimed.

See [Known Open Issues](Documentation/Open_Issues.md), [Submission Readiness](SUBMISSION_READINESS.md), and [the assembly guide](Documentation/Assembly_Guide.md) before printing or evaluating the design.

## AI use

AI tools assisted with parts of the research, CAD development, website / viewer development, debugging, and documentation. The project direction and design decisions were made by the author. AI-assisted outputs still require human review and verification. See [AI_DISCLOSURE.md](AI_DISCLOSURE.md) for the disclosure.
