# GREYHAT hardware · Rev 1

**Current enclosure layout: Rev C.** Open mechanical/GREYHAT-C.FCStd for the 3D assembly or drawings/GREYHAT-C-review.pdf for the illustrated review. mechanical/build_case.py controls the geometry. Older drawings retain their original interface proposals.

**Perfboard electrical revision P1.** Open `electrical/GREYHAT.kicad_pro` in KiCad 10. The schematic defines J1, a 40-pin ribbon input from the Raspberry Pi 4, and J2, a three-pin I²C test socket. See [the schematic](drawings/GREYHAT-perfboard-P1.pdf) and [the component-side pad map](drawings/GREYHAT-perfboard-layout.svg) for placement, jumper endpoints and unpowered continuity checks. The carrier measures **70 × 90 mm**, drawn 70 mm across and 90 mm down when viewed from the component side. [Print the pad map at actual size](drawings/GREYHAT-perfboard-70x90.pdf) and check the 20 mm scale bar. The proposed local grid uses 2.54 mm isolated pads, with A1 centred 5 mm right and 6 mm down from the top-left corner. Verify the physical grid, connector orientation and mounting holes against your board. Enclosure mounting remains open. The older host PDF remains a reference.

P1 uses a straight-through 40-way female-to-female ribbon cable, one through-hole 2×20 shrouded IDC header, one 1×3 female socket and three insulated jumpers. J2 carries ground, SDA1 and SCL1. Supply rails, peripheral power and the final external top GPIO banks remain open. Identify the board models before assigning their pins.

| Work | Editable source | Review output |
| --- | --- | --- |
| Perfboard breakout and jumper nets | electrical/GREYHAT.kicad_sch | drawings/GREYHAT-perfboard-P1.pdf |
| Optional future PCB | electrical/GREYHAT.kicad_pcb (empty starter) | Placement drawing and assembled STEP after layout |
| Case, mounting and external ports | mechanical/build_case.py and generated GREYHAT-C.FCStd | drawings/GREYHAT-C-review.pdf |

## Linux setup

Install KiCad with its symbol and footprint libraries, FreeCAD and a slicer compatible with your printer. P1 was checked with KiCad 10.0.8. On Debian, check availability with `apt-cache policy kicad kicad-symbols kicad-footprints kicad-packages3d freecad prusa-slicer`. Where all have installation candidates, use `sudo apt install kicad kicad-symbols kicad-footprints kicad-packages3d freecad prusa-slicer`. For other distributions use the official downloads below. Open KiCad once and accept its default library tables. From this folder run:

    kicad electrical/GREYHAT.kicad_pro
    kicad-cli sch export pdf -o drawings/GREYHAT-perfboard-P1.pdf electrical/GREYHAT.kicad_sch
    mkdir -p build
    kicad-cli sch erc --exit-code-violations -o build/ERC.txt electrical/GREYHAT.kicad_sch

P1 leaves 37 ribbon header positions unused on the perfboard. The PCB file is an empty starter for a future carrier. The hand-wired build uses the pad map. No MCP server is required to edit the project or run these checks.

## Complete the electrical design

1. Match the ESP32-S3 board and eight-pin nRF24 PA/LNA module to their exact manufacturer references. Record header orientation, physical pin numbers, logic and supply ratings. Record selected display(s), power source and how each board is powered.
2. Draw the power tree and size each rail for simultaneous peak loads. Select the radio controller and assign interfaces. Show both ends of every cable, mating connector, physical pin number and net name. Distinguish Pi header positions from BCM GPIO numbers.
3. Review the schematic against the component documentation and ERC report. Export the wiring PDF and BOM from that revision.
4. For any custom carrier, assign verified footprints and update the PCB from the schematic. Place connectors and mounting holes first, check plug access, route, run DRC and export the assembled STEP. Include separate off-board modules and cables in the mechanical assembly.
5. Follow mechanical/README.md for the enclosure and physical fit test.

[KiCad for Linux](https://www.kicad.org/download/linux/) · [FreeCAD](https://www.freecad.org/downloads.php) · [PrusaSlicer](https://help.prusa3d.com/downloads/prusaslicer) · [Pi 4 Model B datasheet](https://datasheets.raspberrypi.com/rpi4/raspberry-pi-4-datasheet.pdf)
