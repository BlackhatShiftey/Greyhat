# Rev 1 enclosure

Edit GREYHAT-case.scad for enclosure interface changes. Its parameter block controls the dimensions and the PDF export instructions are in the header. The earlier packaging study records the concept. Use this source for current geometry and retain provisional status until verified.

After schematic review and board placement, import the carrier STEP and each module's measured or manufacturer geometry into FreeCAD. Set the board mounting plane and one identified mounting-hole center as assembly datums. Record units in millimetres.

Position the Pi so its USB and Ethernet ports open directly through the side wall. Check with the actual plugs inserted. Model the antenna connection as fitted to the selected module, including pigtail bend and panel hardware if used. Measure display bezel, connector heights, underside clearance and cable paths before placing standoffs or cutting openings.

Use the OpenSCAD reference when building the FreeCAD assembly. Record approved interface changes in the reference first. Use TechDraw for a dimensioned mounting plan, panel cutouts and an assembly section showing lid clearance. Export a small port-and-standoff test piece to STL first. Check it with the actual board, plugs and fasteners. Once the fit is confirmed, export the base and lid separately and slice for the actual printer, nozzle and material.

The two-page interior drawing uses the `inside` and `access` views of GREYHAT-case.scad. Pass each view to OpenSCAD with -D, render both SVGs as described in the source header, and combine the PDFs in that order. GH-M02 locates the modules. GH-M03 covers display, rail and service access.
