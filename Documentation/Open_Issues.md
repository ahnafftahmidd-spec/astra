# Known open issues and verification status

This file separates checks that can be automated from checks that require the actual hardware, a print, or a human review. A successful STL mesh check is not proof of a working physical assembly.

## CAD and mechanical design

- [ ] Compile every intended assembly state in OpenSCAD and inspect the rendered geometry.
- [ ] Check deployed, intermediate, and stowed wing positions for collisions and interference.
- [ ] Print the hinge test and verify the 3 mm pin fit, knuckle clearance, and free movement.
- [ ] Verify the panel pocket and frame clearances against the actual solar panels.
- [ ] Measure the real controller boards, camera board, sensors, connectors, and servo envelopes before finalizing their mounts.
- [ ] Add the matching M2 lock-bar holes to the frame rims or revise the lock-bar design and fastener schedule.
- [ ] Add a positive retention method for both electronics trays.
- [ ] Verify the ESP32-S3 camera / USB connector access and cable bend radius against the actual board.
- [ ] Confirm the no-podium assembly's intended support and stability on a flat surface.
- [ ] Check wall thicknesses, overhangs, and small features in a slicer before printing.

## Electronics and integration

- [ ] Produce a pin-accurate wiring diagram for the Pico 2, ESP32-S3, PCA9685, INA219 modules, solar power manager, servos, and panels.
- [ ] Verify controller-to-controller communication and logic voltage compatibility.
- [ ] Verify solar panel electrical ratings and the series / parallel arrangement against the selected power manager.
- [ ] Confirm the battery chemistry, cell configuration, charge limits, protection, and power-manager compatibility from the actual component documentation.
- [ ] Design and verify a separate servo power path with adequate current capacity.
- [ ] Confirm sensor placement, connector types, cable routing, and strain relief.
- [ ] Add firmware only if it is within the declared submission scope; do not imply firmware is included when it is not.

## Files, media, and submission

- [ ] Add the newest validated candidate STL as `STL/astra_v4_premium_nopodium_FINAL.stl`. The candidate file was supplied separately and is not yet present in the repository.
- [ ] Add genuine CAD screenshots for deployed, stowed, hinge-detail, and electronics-layout views.
- [ ] Add a wiring diagram when the electrical architecture is finalized.
- [ ] Keep CAD screenshots clearly distinguished from photographs of a physical prototype.
- [ ] Review the BOM prices, supplier links, quantities, and ownership status immediately before submission.
- [ ] Confirm the submission rules, required deliverables, file-size limits, and AI disclosure requirements for the specific competition or program.

## Checks already completed on the separately supplied candidate STL

The candidate named `astra_v4_premium_nopodium2nd.stl` was inspected locally:

- Binary STL length matches its triangle-count header.
- 28,250 triangles.
- Bounding dimensions: 1310 × 180.7 × 201 mm (assuming the CAD's millimetre convention).
- Watertight: yes.
- Consistent face winding: yes.
- 22 disconnected mesh components.

The 22 components are reported for reviewer awareness; they are not automatically a defect for an assembly export. Their intended separation and physical relationships still need visual inspection.

**Important:** These results describe the separately supplied candidate file, not necessarily the older STL currently committed in the repository. The candidate is not considered published until it is added to the repository and the repository's own workflow validates it.
