# GREYHAT hardware · Rev 1

**Current enclosure layout: Rev C.** Open mechanical/GREYHAT-C.FCStd for the 3D assembly or drawings/GREYHAT-C-review.pdf for the illustrated review. mechanical/build_case.py controls the geometry. Older drawings retain their original interface proposals.

Open **electrical/GREYHAT.kicad_pro** in KiCad. The schematic contains the Raspberry Pi 4 Model B header from the KiCad connector library. J1 represents the host interface and is excluded from carrier PCB placement. Its graphic groups pins by function. Use physical pin numbers when preparing a harness. The drawing is an interface reference, with no wires assigned yet.

| Work | Editable source | Review output |
| --- | --- | --- |
| Pin assignments, power and harness | electrical/GREYHAT.kicad_sch | drawings/GREYHAT-host-draft.pdf |
| Carrier footprints, routing and board outline | electrical/GREYHAT.kicad_pcb (empty starter) | Placement drawing and assembled STEP after layout |
| Case, mounting and external ports | mechanical/build_case.py and generated GREYHAT-C.FCStd | drawings/GREYHAT-C-review.pdf |

## Linux setup

Install KiCad with its symbol and footprint libraries, FreeCAD and a slicer compatible with your printer. Install KiCad 9 or later for these files. On Debian, check availability with `apt-cache policy kicad kicad-symbols kicad-footprints kicad-packages3d freecad prusa-slicer`. Where all have installation candidates, use `sudo apt install kicad kicad-symbols kicad-footprints kicad-packages3d freecad prusa-slicer`. For other distributions use the official downloads below. Open KiCad once and accept its default library tables. From this folder run:

    kicad electrical/GREYHAT.kicad_pro
    kicad-cli sch export pdf -o drawings/GREYHAT-host-draft.pdf electrical/GREYHAT.kicad_sch
    mkdir -p build
    kicad-cli sch erc --exit-code-violations -o build/ERC.txt electrical/GREYHAT.kicad_sch
    kicad-cli pcb drc --exit-code-violations -o build/DRC.txt electrical/GREYHAT.kicad_pcb

The starter intentionally has open pins and no board outline. Review rule violations as the design progresses. No MCP server is required to edit the project or run these checks.

## Complete the electrical design

1. Match the ESP32-S3 board and eight-pin nRF24 PA/LNA module to their exact manufacturer references. Record header orientation, physical pin numbers, logic and supply ratings. Record selected display(s), power source and how each board is powered.
2. Draw the power tree and size each rail for simultaneous peak loads. Select the radio controller and assign interfaces. Show both ends of every cable, mating connector, physical pin number and net name. Distinguish Pi header positions from BCM GPIO numbers.
3. Review the schematic against the component documentation and ERC report. Export the wiring PDF and BOM from that revision.
4. For any custom carrier, assign verified footprints and update the PCB from the schematic. Place connectors and mounting holes first, check plug access, route, run DRC and export the assembled STEP. Include separate off-board modules and cables in the mechanical assembly.
5. Follow mechanical/README.md for the enclosure and physical fit test.

[KiCad for Linux](https://www.kicad.org/download/linux/) · [FreeCAD](https://www.freecad.org/downloads.php) · [PrusaSlicer](https://help.prusa3d.com/downloads/prusaslicer) · [Pi 4 Model B datasheet](https://datasheets.raspberrypi.com/rpi4/raspberry-pi-4-datasheet.pdf)
