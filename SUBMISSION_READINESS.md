# ASTRA Design Submission Readiness

**Submission target:** Design Submission  
**Repository:** https://github.com/ahnafftahmidd-spec/astra  
**Status:** In preparation — not yet a complete submission package.

This file is a truthful hand-off checklist. A checked item means the corresponding evidence has actually been added or verified. Do not treat planned parts, untested CAD, or empty media folders as completed work.

## Present in the repository

- [x] Parametric OpenSCAD source files are present in `CAD/`.
- [x] One full-assembly STL is present: `STL/astra_v4_premium_nopodium.stl`.
- [x] Preliminary assembly guide is present.
- [x] Starting-point print settings are documented.
- [x] Open design issues and assumptions are documented.
- [x] AI usage disclosure is present at the repository root.
- [x] Preliminary BOM CSV now includes product links and cart-derived prices.

## Required work before submission

- [ ] Open and compile the current top-level OpenSCAD design in OpenSCAD; record the exact version and any warnings/errors.
- [ ] Resolve and document the export-script/source mismatch before relying on automated part exports.
- [ ] Export individual printable parts and add them to `STL/`.
- [ ] Provide STEP files for each modeled part if available. OpenSCAD source and STL do not substitute for STEP files when the submission asks for STEP.
- [ ] Confirm with the Fallen organizers whether the editable OpenSCAD source is acceptable as the assembly source, or provide an accepted native assembly file / Onshape link.
- [ ] Add real screenshots/renders of the full assembly, PCB (if one exists), and schematic/wiring diagram (if one exists) to `Renders/`.
- [ ] Confirm the BOM quantities, current prices, and whether each item is already owned or still to be purchased.
- [ ] Add missing hardware, fasteners, wiring, power distribution, connectors, and fabrication costs to the BOM after the design is finalized.
- [ ] Add firmware/source code if firmware is part of the design. If no firmware is developed for this iteration, say so explicitly in the submission.
- [ ] Test the mechanical design: hinge fit, folding motion, clearances, servo mounting, board fit, cable routing, and stability.
- [ ] Update the README with genuine project screenshots and a clear explanation of what has and has not been tested.

## Electronics evidence

The repository currently does not contain a KiCad project, PCB layout, schematic, or firmware directory. Do not claim these exist. If the electronics are wired using modules rather than a custom PCB, add a real wiring diagram and explain that no custom PCB is included in this iteration. If a PCB is planned, add the native design files and Gerbers when they exist.

## AI disclosure

- [x] `AI_DISCLOSURE.md` exists and is linked from the README.
- [ ] In the submission form, tick **I used AI on this project** and describe the actual uses accurately.

## Final review

Only mark the project ready after the source has been compiled, the final design evidence is present, and the creator has checked every statement in the submission form. This checklist does not certify that the design works or that it has been physically built.
