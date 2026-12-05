# Rev C mechanical source

Open GREYHAT-C.FCStd in FreeCAD. Hide the Display lid and Housing groups to see the internals. Select a component by name in the model tree. Use GREYHAT-C.step in other solid CAD systems. All sizes are in millimetres. The placement source is build_case.py. Regenerate both CAD files with the command in its header. The older OpenSCAD sheet and interior PDFs document the superseded Rev A/B layout.

| Face | Rev C placement | Open decisions |
| --- | --- | --- |
| Front | Provisional display in removable bezel | Screen model, touch interface and mounting pattern |
| Bottom | Four USB-A and one USB-C panel receptacle | Select lead lengths, hub or Pi port assignment, data rates, and whether USB-C supplies power or carries data |
| Right | Pi Ethernet extension plus two auxiliary RJ45 positions | Choose couplers, adapters or switch, plug depth and route. The extra jacks have no defined network function yet. |
| Top | Antenna row toward display, two GPIO connector banks toward rear | Select rail connector, pitch, pin count, ground positions, keying, voltage and antenna style |
| Inside | Pi, S3, RP2350, two C5 boards, radio options, hub, four accessory reserves and protected battery envelope | Replace placeholders with identified parts, add wiring, mounting hardware, cable keepouts and thermal clearance |
| Pi underside | Native microSD with internal service access | Verify card withdrawal space with adjacent modules fitted |

Right side groups the panel jacks near the Pi native LAN connector. The Pi retains its fixed native USB and Ethernet sockets. Bottom USB and side Ethernet use panel interconnects. Each auxiliary port requires actual backing hardware. The rear mechanical strips from earlier studies are superseded by top GPIO access. Contact geometry is illustrative only. Cutouts follow provisional connector envelopes. Screen and board stack heights, supports, battery retention, ventilation and cable routing remain for detailed design.
