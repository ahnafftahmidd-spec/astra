# ASTRA submission readiness

**Status: not yet submission-complete.** The repository documents the available CAD screenshots, the absence of a PCB, the USD BOM conversion, and a verified automated per-part STEP export. The STEP export workflow completed successfully on 2026-12-04 and generated all 13 expected files.

## Repository and documentation

- [x] Public repository and main branch confirmed.
- [x] README includes the available CAD screenshots.
- [x] README clearly states that no custom PCB exists yet.
- [x] README clearly states that no pin-accurate schematic exists yet.
- [x] BOM uses USD columns and records the exchange-rate basis for the converted total.
- [x] GitHub Actions includes a FreeCAD-based STEP export for 13 individual modeled parts.
- [x] Confirmed successful Actions run creates and verifies all 13 STEP files: [workflow run](https://github.com/ahnafftahmidd-spec/astra/actions/runs/47344942812).
- [x] MIT license is present.

## CAD exports

- [x] OpenSCAD source files for the assembly and individual modeled parts are in `CAD/`.
- [x] STEP export macro at `scripts/export_step.FCMacro`.
- [x] Successful workflow produced the `astra-cad-exports-and-report` artifact containing STL, STEP, and reports.
- [ ] Download and inspect the STEP artifact locally.
- [ ] Confirm the STEP files open correctly in a separate CAD application.
- [ ] Confirm whether the submission accepts faceted STEP geometry; these are mesh-derived STEP exports, not native parametric solids.

## Final assembly file

- [x] Separately supplied candidate STL inspected: 28,250 triangles, 1310 × 180.7 × 201 mm, watertight, consistent winding.
- [ ] Commit the candidate file to `STL/astra_v4_premium_nopodium_FINAL.stl`. The GitHub connection used for this documentation update cannot transfer the binary attachment, so this exact file is still missing from the repository.
- [ ] Confirm the committed file's GitHub download works and the workflow validates that exact committed export.

## Mechanical and electrical verification

- [ ] Compile and inspect the full CAD in OpenSCAD.
- [ ] Check deployed / folded motion and clearances.
- [ ] Print and test the hinge.
- [ ] Verify actual component dimensions and mounting.
- [ ] Complete tray retention, lock-bar holes, and connector access.
- [ ] Design and document a custom PCB only if the final architecture requires one.
- [ ] Complete a pin-accurate wiring schematic and power-system verification.
- [ ] Test the physical assembly before describing it as a working prototype.

## Presentation and submission

- [x] Add the available CAD screenshots to the README.
- [ ] Add genuine PCB images only if a PCB is designed.
- [ ] Add a verified wiring schematic when the wiring is finalized.
- [ ] Review BOM pricing and component availability.
- [ ] Check the actual competition brief for required file formats, documentation, AI disclosure, and deadlines.
- [ ] Create a tagged GitHub release after the final binary and checks are complete.

## Important interpretation

A mesh validation pass checks geometry data integrity, not mechanical fit, structural strength, hinge function, electrical safety, or real-world performance. The STEP files are faceted mesh-derived exports, not native parametric solids. The project should be presented honestly as a design-stage CAD project until the relevant physical tests are completed.
