# ASTRA submission readiness

**Status: not yet submission-complete.** The repository documents the available CAD screenshots, the absence of a PCB, the USD BOM conversion, and a verified automated per-part STEP export. The latest export workflow completed successfully on 2026-12-05 and generated, verified, and committed all 25 individual component STEP files.

## Repository and documentation

- [x] Public repository and main branch confirmed.
- [x] README includes the available CAD screenshots.
- [x] README clearly states that no custom PCB exists yet.
- [x] README clearly states that no pin-accurate schematic exists yet.
- [x] BOM uses USD columns and records the exchange-rate basis for the converted total.
- [x] GitHub Actions includes a FreeCAD-based STEP export for all 25 individual component instances.
- [x] Successful Actions run generated and verified all 25 STEP files: [workflow run](https://github.com/ahnafftahmidd-spec/astra/actions/runs/47479947794).
- [x] All 25 generated STEP files are committed in `STEP/`.
- [x] MIT license is present.

## CAD exports

- [x] OpenSCAD source for the current no-podium assembly and individual component exports is in `CAD/`.
- [x] STEP export macro at `scripts/export_step.FCMacro`.
- [x] Successful workflow generated assembly and individual component STL files, validated meshes, and exported 25 STEP files.
- [x] The 25 STEP files are committed in the repository under `STEP/`.
- [ ] Download and inspect the STEP files locally.
- [ ] Confirm the STEP files open correctly in a separate CAD application.
- [ ] Confirm whether the submission accepts faceted STEP geometry; these are mesh-derived STEP exports, not native parametric solids.

## Final assembly file

- [x] Separately supplied candidate STL inspected: 28,250 triangles, 1310 × 180.7 × 201 mm, watertight, consistent winding.
- [ ] Confirm the separately supplied candidate STL is the same as the latest workflow-generated assembly export.
- [ ] Confirm the committed assembly STL's GitHub download works.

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
- [ ] Create a tagged GitHub release after the remaining checks are complete.

## Important interpretation

A mesh validation pass checks geometry data integrity, not mechanical fit, structural strength, hinge function, electrical safety, or real-world performance. The STEP files are faceted mesh-derived exports, not native parametric solids. The project should be presented honestly as a design-stage CAD project until the relevant physical tests are completed.
