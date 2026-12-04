# Electronics and Power Architecture — Current Planning Record

This document records the hardware items in the creator-provided shopping cart. It is not a verified electrical design or a claim that the hardware has been purchased, wired, or tested.

## Cart-listed components

| Component | Quantity | Intended project role (provisional) |
|---|---:|---|
| Raspberry Pi Pico 2 / RP2350 board | 1 | Main control / real-time I/O candidate |
| ESP32-S3 CAM N16R8 | 1 | Camera and wireless/communications candidate |
| MG996R servo | 2 | Mechanical actuation / tracking candidate |
| PCA9685 16-channel driver | 1 | Servo PWM expansion candidate |
| INA219 sensor | 2 | Voltage/current monitoring candidate |
| Solar Power Manager Module (D) | 1 | Solar input / power-management candidate |
| 6V 160mA mini solar panel | 8 | Solar generation array candidate |

Roles above are provisional interpretations of the component types. The final controller split, bus connections, power rails, panel wiring, battery choice, charging configuration, and servo supply have not been verified in this repository.

## Electrical design evidence still required

- Final block diagram showing Pico 2, ESP32-S3, sensors, servo driver, actuators, and power paths.
- Wiring diagram with connector names, pin assignments, voltage levels, and common-ground details.
- Solar-panel series/parallel arrangement and expected voltage/current.
- Power-manager documentation: exact supported battery chemistry, charge limits, output rails, and current limits from its datasheet.
- Servo power budget and separate supply/regulation plan; do not assume the controller board can power MG996R servos directly.
- INA219 placement and measurement ranges.
- Firmware repository files and a description of each controller's responsibilities, if firmware is part of the submission.
- Bench-test results for each power rail and subsystem.

## Custom PCB status

No KiCad project files or Gerbers were present in the repository when this document was created. If this iteration uses breakout modules and point-to-point wiring rather than a custom PCB, state that clearly in the submission and provide a wiring diagram instead. Do not create placeholder PCB files and represent them as a finished design.
