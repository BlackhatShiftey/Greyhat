// GREYHAT enclosure | GH-M01 | Rev A | canonical mechanical reference
// Units: mm. Use "inside" for the interior map, "sheet" for the interface drawing or "pi" for board references in assemblies.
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
// GH-M02 uses the placements in packaging study B, rounded to whole mm.
// Case datum = lower left in front view. Values below are planning envelopes.
pi_xy = [151,27];
radio_names = ["C5 / 1","C5 / 2","nRF / 1","nRF / 2","CC1101","SX1262","Spare","Spare"];
module zone(xy, size, title, note) {
    translate(xy) {
        outline(size);
        label([3,size.y/2+1],title,3.3);
        label([3,size.y/2-6],note,2.6);
    }
}
module inside() {
    outline([360,218]);
    label([9,203],"GREYHAT  /  Interior placement",6.2);
    label([9,195],"GH-M02   /   REV B      |      Front view with display removed      |      Units: mm",3);
    line([9,191],[351,191]);
    translate([10,26]) {
        outline([body.x,body.y],r=24,w=.8);
        for(i=[0:len(radio_names)-1]) translate([15+i*27,105]) {
            outline([22,48]);
            if (i<2) { label([2,27],"ESP32",3); label([2,20],radio_names[i],3); }
            else label([2,22],radio_names[i],3);
            if(i<6) {
                line([11,49],[11,53]);
                line([8.8,51],[11,53]);
                line([13.2,51],[11,53]);
            }
        }
        zone([22,25],[55,30],"ESP32-S3","Controller reserve");
        zone([83,25],[58,30],"Powered USB hub","Module reserve");
        zone([22,64],[48,31],"RP2350","Proposed reserve");
        zone([75,64],[66,31],"GNSS / NFC / audio / RTC","Accessory reserve");
        translate([213,86]) {
            outline([27,14]); label([2,5],"LAN 2*",3.1);
        }
        translate(pi_xy) {
            pi_ref();
            label([9,30],"Raspberry Pi 4B",4);
            label([9,23],str(pcb.x," x ",pcb.y," PCB"),3);
            for(i=[0:2]) label([62,port_y[i]-1],i<2?str(port_name[i]," x2"):port_name[i],2.8);
            label([3,13],"microSD below",2.6);
            line([2,16],[0,pcb.y/2]);
        }
        label([22,9],"Rear layer: battery behind electronics; pack dimensions open.",3);
    }
    label([258,177],"Reading the plan",4.2);
    label([258,165],"TOP EDGE",3.3);
    label([258,157],"Arrows show antenna direction.",2.9);
    label([258,150],"Slot outlines reserve space only.",2.9);
    label([258,143],"Board and jack fit need measurement.",2.9);
    label([258,130],"RIGHT WALL",3.3);
    label([258,122],"Pi ports face the case side.",2.9);
    label([258,115],"Crosses locate its four mount centers.",2.9);
    label([258,108],"*LAN 2 is a separate adapter reserve.",2.9);
    label([258,95],"DEPTH ORDER",3.3);
    label([258,87],"Front: display and bezel",2.9);
    label([258,80],"Middle: boards and connectors",2.9);
    label([258,73],"Rear: battery and service access",2.9);
    label([258,60],"FIT STATUS",3.3);
    label([258,52],str("Outer envelope ",body.x," x ",body.y," x ",body.z,"."),2.9);
    label([258,45],"Case size and all placements provisional.",2.9);
    label([258,38],"Confirm plug, cable and lid clearances.",2.9);
    line([9,20],[351,20]);
    label([9,12],"Placement source: GREYHAT Rev 1 packaging study, view B. Pi geometry: RP-008341-DS-1, figure 1.",2.8);
    label([9,5],"C5 and nRF pairs, optional modules and spare slots carry forward the concept inventory. Quantities and module sizes await confirmation.",2.6);
}
// Rear coordinates traced from packaging study D. Rail profiles and fasteners TBD.
module access_sheet() {
    outline([360,218]);
    label([9,203],"GREYHAT  /  Panel and service access",6.2);
    label([9,194],"GH-M03   /   REV A      |      Face views and enlarged connector detail      |      Planning geometry",3);
    line([9,189],[351,189]);
    for(i=[0,1]) translate([10+i*134,88]) scale(.5) {
        outline([body.x,body.y],r=24,w=1);
        if(i==0) {
            translate([(body.x-display.x)/2,(body.y-display.y)/2]) outline(display,w=1);
            label([59,78],"Display assembly",6);
            label([53,62],str(display.x," x ",display.y," provisional"),5);
        } else {
            for(y=[14,132]) translate([27,y]) {
                outline([186,9],w=.8); label([53,2],y==132?"Upper mounting rail":"Lower mounting rail",4.5);
            }
            label([47,78],"Battery / service area",6);
        }
    }
    label([10,173],"FRONT  /  display installed",3.8);
    label([144,173],"REAR  /  mechanical rails",3.8);
    label([273,173],"PI PORT FACES",3.8);
    label([273,163],"Enlarged identification detail",2.8);
    for(i=[0,1]) translate([274,140-i*24]) {
        outline([22,17]);
        for(y=[2,10]) translate([3,y]) outline([16,5],w=.5);
        label([26,7],i==0?"USB 2.0 x 2":"USB 3.0 x 2",3);
    }
    translate([274,94]) { outline([22,16]); label([26,6],"RJ45 x 1",3); }
    line([9,82],[351,82]);
    label([10,72],"Display and harness",4);
    label([10,62],"Bezel, visible area and mounting pattern",2.7);
    label([10,56],"depend on the display model. Reserve",2.7);
    label([10,50],"space behind it for power, video and",2.7);
    label([10,44],"touch cables as fitted.",2.7);
    label([144,72],"Rear mounting rails",4);
    label([144,62],"Rail zones from concept view D.",2.7);
    label([144,56],"Select the mating profile, spacing,",2.7);
    label([144,50],"fasteners and load requirement before",2.7);
    label([144,44],"adding bosses or cutting the shell.",2.7);
    label([273,72],"Card and cable access",4);
    label([273,62],"Pi microSD is under the PCB.",2.7);
    label([273,56],"Card exits opposite USB / LAN.",2.7);
    label([273,50],"Provide reach and withdrawal space",2.7);
    label([273,44],"through the opened service area.",2.7);
    line([9,29],[351,29]);
    label([10,19],"The Pi USB sockets and microSD slot are on-board. Hub port count, front-panel extensions and an external SD reader require separate selections.",2.9);
    label([10,9],"Drawing units: mm. Port icons show quantities only. Check the actual plug shells, card travel and enclosure wall thickness for final apertures.",2.8);
}
if (view=="access") access_sheet();
else if (view=="sheet") sheet();
else if (view=="inside") inside();
else if (view=="pi") pi_ref();
else assert(false,"Unknown view");
