# ASTRA electronics plan

This is the electronics plan based on the parts in my shopping cart. The roles below are what I currently intend to use each part for. I have not finished or tested the wiring yet.

## Parts and planned roles

| Part | Qty. | Planned role |
|---|---:|---|
| Raspberry Pi Pico 2 / RP2350 board | 1 | Main controller |
| ESP32-S3 CAM N16R8 | 1 | Camera and wireless communication |
| MG996R servo | 2 | Tracking mechanism |
| PCA9685 16-channel driver | 1 | Servo control |
| INA219 sensor | 2 | Voltage and current measurement |
| Solar Power Manager Module D | 1 | Solar and battery power management |
| 6V 160mA mini solar panel | 8 | Solar power generation |

These are planned roles, not a confirmed wiring diagram. I still need to decide and verify how the two controllers communicate, how the panels are connected, which battery to use, and how the servos will be powered.

## What I still need to work out

- A block diagram showing how the controllers, sensors, servos, and power system connect.
- A wiring diagram with the actual pins, connectors, and voltage levels.
- The solar-panel series/parallel arrangement.
- The exact battery and charging setup supported by the power manager.
- A separate power plan for the MG996R servos.
- Where the INA219 sensors will be connected.
- Firmware, if it is part of this version of the project.

## PCB

There is no custom PCB design or Gerber file in the repository. If I use separate modules and wires for this version, I will document the actual wiring instead of claiming that a PCB exists.
