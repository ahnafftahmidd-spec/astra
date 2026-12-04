# ASTRA submission readiness

**Status: not yet submission-complete.** The repository structure and automated mesh-validation workflow have been improved, but several items require a physical build or the competition's exact rules.

## Repository and documentation

- [x] Public repository and main branch confirmed.
- [x] README rewritten to describe the project, source layout, build process, limitations, and AI disclosure.
- [x] Known open issues separated into mechanical, electrical, and submission checks.
- [x] GitHub Actions now exports the no-podium assembly as well as the individual part files.
- [x] STL validation now requires the final assembly export and records mesh properties.
- [x] Git ignore rules allow the specifically named final assembly STL to be committed.
- [x] MIT license is present.

## Final assembly file

- [x] Separately supplied candidate STL inspected: 28,250 triangles, 1310 × 180.7 × 201 mm, watertight, consistent winding.
- [ ] Commit the candidate file to `STL/astra_v4_premium_nopodium_FINAL.stl`. The GitHub connection used for this documentation update cannot transfer the binary attachment, so this file is still missing from the repository.
- [ ] Confirm the committed file's GitHub download works and the workflow validates that exact committed export.

## Mechanical and electrical verification

- [ ] Compile and inspect the full CAD in OpenSCAD.
- [ ] Check deployed / folded motion and clearances.
- [ ] Print and test the hinge.
- [ ] Verify actual component dimensions and mounting.
- [ ] Complete tray retention, lock-bar holes, and connector access.
- [ ] Complete a pin-accurate wiring diagram and power-system verification.
- [ ] Test the physical assembly before describing it as a working prototype.

## Presentation and submission

- [ ] Add genuine CAD renders / screenshots to `Renders/`.
- [ ] Add a wiring diagram if required by the submission.
- [ ] Review BOM pricing and component availability.
- [ ] Check the actual competition brief for required file formats, documentation, AI disclosure, and deadlines.
- [ ] Create a tagged GitHub release after the final binary and checks are complete.

## Important interpretation

A mesh validation pass checks geometry data integrity, not mechanical fit, structural strength, hinge function, electrical safety, or real-world performance. The project should be presented honestly as a design-stage CAD project until the relevant physical tests are completed.
