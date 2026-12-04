```text
          ___                             .-.     
         (   )                           /    \
  .---.   | | .-.    ___ .-.     .---.   | .`. ;  
 / .-, \  | |/   \  (   )   \   / .-, \  | |(___) 
(__) ; |  |  .-. .   |  .-. .  (__) ; |  | |_     
  .'\`  |  | |  | |   | |  | |    .'\`  | (   __)   
 / .'| |  | |  | |   | |  | |   / .'| |  | |      
| /  | |  | |  | |   | |  | |  | /  | |  | |      
; |  ; |  | |  | |   | |  | |  ; |  ; |  | |      
' `-'  |  | |  | |   | |  | |  ' `-'  |  | |      
`.__.'_. (___)(___) (___)(___) `.__.'_. (___)
```

# ASTRA

ASTRA is a CubeSat-inspired tabletop project. I am designing it around a small spacecraft-style body, two folding solar wings, electronics trays, and a solar-tracking head.

The CAD is made in OpenSCAD. The project is still at the design stage, so the parts and electronics have not all been tested in a physical build.

## Project files

- `CAD/` — OpenSCAD source files.
- `STL/astra_v4_premium_nopodium.stl` — exported full-assembly model.
- `Documentation/BOM.csv` — parts list and the prices from my shopping cart.
- `Documentation/Fastener_Schedule.csv` — planned screws, pins, and fasteners.
- `Documentation/Assembly_Guide.md` — current assembly outline.
- `Documentation/Print_Settings.md` — starting print settings.
- `Documentation/Hardware_Architecture.md` — current electronics plan.
- `Documentation/Open_Issues.md` — things that still need checking.
- `SUBMISSION_READINESS.md` — work left before submission.

## Open the model

I made a browser-based viewer for the STL:

[Open ASTRA CAD Studio](https://ahnafftahmidd-spec.github.io/astra/)

You can also download the [assembly STL](STL/astra_v4_premium_nopodium.stl) or open the editable files in `CAD/`.

## View the CAD source

1. Install OpenSCAD.
2. Download or clone this repository.
3. Open `CAD/astra_v4_premium_nopodium.scad`.
4. Keep the other CAD files in the same folder so the includes work.
5. Check the dimensions and assumptions before printing anything.

The OpenSCAD source has not yet been compiled and checked by me. The STL in this repository is an assembly export; individual part exports still need to be checked.

## Current design notes

- The solar wings are designed to fold by hand.
- The MG996R servos are intended for the tracking mechanism, not for folding the wings.
- The hinge design uses printed knuckles and 3 mm pins.
- Some board dimensions and mounting spaces are still assumptions. I need to compare them with the actual components.

## Electronics

The BOM is based on the items and prices in my shopping cart. I have marked ownership as unconfirmed because a cart does not show which parts I already own. Prices can change, and shipping is not included.

The electronics layout is still a plan. The controller connections, power rails, solar-panel wiring, battery setup, and servo supply need to be worked out and tested. There is no custom PCB or firmware included in this repository at the moment.

## What still needs work

I still need to compile the CAD, check the fit and folding movement, finish the wiring diagram, and add real screenshots of the design. The current limitations are listed in [Open Issues](Documentation/Open_Issues.md).

This is a design-stage project, not a completed or tested physical prototype.

## AI use

I used AI tools for parts of the research, CAD and website development, debugging, and documentation. I made the project decisions and directed the work, but AI-assisted output still needs to be checked. The full details are in [AI_DISCLOSURE.md](AI_DISCLOSURE.md).
