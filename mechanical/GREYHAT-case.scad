// GREYHAT enclosure | GH-M01 | Rev A | canonical mechanical reference
// Units: mm. Use "sheet" for drawing export or "pi" for board references in assemblies.
// Export from repo root with: openscad -o build/case.svg mechanical/GREYHAT-case.scad
// For solid drawing ink, run: sed -i 's/stroke="black" fill="lightgray"/stroke="none" fill="black"/g' build/case.svg
// Then: inkscape build/case.svg --export-filename=drawings/GREYHAT-case.pdf
view = "sheet";
$fn = 64;

// Provisional outer envelopes from greyhat_rev1_layout(1).svg, views A and C.
// Centered display is a placement proposal. Its outline is the assembly envelope.
body = [240,155,110];
display = [176,109];

// Raspberry Pi 4 Model B datasheet RP-008341-DS-1, section 3, figure 1.
// Local origin = lower left of PCB, looking at components; USB and LAN face +X.
pcb = [85,56];
corner = 3;
first_hole = [3.5,3.5];
pitch = [58,49];
port_y = [9,27,45.75]; // USB2, USB3, Ethernet; PCB bottom edge datum
port_name = ["USB 2","USB 3","Ethernet"];

// Layout graphics only. Crosshairs are center marks, not drill diameters.
module line(a,b,w=.32) {
    hull() for(p=[a,b]) translate(p) circle(d=w,$fn=12);
}
module outline(size,r=0,w=.45) {
    difference() {
        offset(r=r) translate([r,r]) square(size-[2*r,2*r]);
        offset(delta=-w) offset(r=r) translate([r,r]) square(size-[2*r,2*r]);
    }
}
module label(p,s,h=2.8) {
    translate(p) text(s,size=h,font="Liberation Sans",valign="baseline");
}
module center_mark(p) {
    line(p-[2,0],p+[2,0]); line(p-[0,2],p+[0,2]);
}
module pi_ref() {
    outline(pcb,corner);
    for(i=[0,1],j=[0,1]) center_mark(first_hole+[i*pitch.x,j*pitch.y]);
    for(y=port_y) line([pcb.x-2,y],[pcb.x+2,y]);
}
module sheet() {
    // Sheet coordinates only; front and side geometry shown at half size.
    outline([350,212],w=.45);
    label([8,198],"GREYHAT  /  Enclosure interfaces",6.6);
    label([8,190],"GH-M01   /   REV A     |     Mechanical design reference     |     Dimensions in mm",3);
    line([8,186],[342,186]);
    label([8,177],"01   FRONT ENVELOPE",3.6);
    translate([12,85]) scale(.5) {
        outline([body.x,body.y]);
        translate([(body.x-display.x)/2,(body.y-display.y)/2]) outline(display,w=.7);
    }
    label([15,166],str(body.x," wide x ",body.y," high   /   provisional"));
    label([38,126],"Display assembly");
    label([38,119],str(display.x," x ",display.y," assumed"));
    label([12,79],"Outer extent only. Corner profile and bezel cutout open.",2.5);
    label([150,177],"02   RIGHT WALL",3.6);
    translate([150,85]) scale(.5) outline([body.z,body.y],w=.7);
    label([150,166],str(body.z," deep   /   provisional"));
    label([154,127],"Direct access");
    label([154,120],"USB + Ethernet");
    label([150,79],"Front at left. Apertures pending.",2.5);
    label([220,177],"03   PI 4B MOUNTING REFERENCE",3.6);
    translate([226,101]) pi_ref();
    for(i=[0:2]) label([315,100+port_y[i]],port_name[i],2.7);
    label([226,163],str(pcb.x," x ",pcb.y," PCB   /   component side"));
    label([226,94],"Crosses = mounting centers. Ticks = port centerlines.",2.6);
    label([226,88],str("Hole pitch ",pitch.x," x ",pitch.y,".  First center (",first_hole.x,", ",first_hole.y,")."),2.6);
    label([226,82],str("Port centers from bottom edge: ",port_y[0],", ",port_y[1],", ",port_y[2],"."),2.6);
    line([8,72],[342,72]);
    label([8,62],"Placement and fit",4.2);
    label([8,53],"Align the Pi connector faces with the right wall. Set the board offset using the actual plugs and wall thickness.");
    label([8,45],"Place radio modules at the antenna edge. Locate holes after checking the fitted connector or pigtail, retention and tool access.");
    label([8,37],"Before print release, measure the display bezel, module footprints, standoff height, plug shells, battery and cable clearances.");
    label([8,29],"Case fasteners, cooling openings, shell thickness and lid joint remain open. No case drilling or cutting dimensions are released.");
    line([8,23],[342,23]);
    label([8,15],"SOURCES   /   Raspberry Pi 4 Model B datasheet RP-008341-DS-1, fig. 1   |   GREYHAT Rev 1 mechanical packaging study, views A and C",2.7);
    label([8,7],"Mechanical authority: mechanical/GREYHAT-case.scad     |     Electrical authority: electrical/GREYHAT.kicad_sch",2.7);
}
if (view=="sheet") sheet();
else if (view=="pi") pi_ref();
else assert(false,"Unknown view");
