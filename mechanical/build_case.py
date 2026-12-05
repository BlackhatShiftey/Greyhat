"""Generate the GREYHAT Rev C fit-study assembly. Run from the repository root:
PYTHONPATH=/usr/lib/freecad/lib /usr/bin/python3 mechanical/build_case.py
Coordinates in mm: +X right, +Y top/antennas, +Z toward front/display.
Only Pi PCB outline and mounting centers are manufacturer dimensions.
"""
import json
from pathlib import Path
import FreeCAD as A
import Part
from FreeCAD import Vector as V

doc = A.newDocument("GREYHAT")
out = Path("mechanical")
cache = Path("build/assembly")
cache.mkdir(parents=True, exist_ok=True)
width, height, depth = 240, 155, 110
wall = 3
usb_x = [36, 68, 100, 132]
usb_c_x = 177
jack_y = [30, 63, 96]
radio_x = [22, 50, 78, 106, 134, 162]
rail_x = [20, 120]
groups = {}
meshes = []
def box(x,y,z,w,h,d):
    return Part.makeBox(w,h,d,V(x,y,z))
def cyl(x,y,z,r,h,direction=(0,0,1)):
    return Part.makeCylinder(r,h,V(x,y,z),V(*direction))
def rounded(x,y,z,w,h,d,r):
    s=box(x,y,z,w,h,d)
    return s.makeFillet(r,[e for e in s.Edges if e.BoundBox.ZLength>d-.01])
def add(group,name,shape,color):
    if group not in groups:
        groups[group]=doc.addObject("App::DocumentObjectGroup","Group")
        groups[group].Label=group
    obj=doc.addObject("Part::Feature","Part")
    obj.Label=name
    obj.Shape=shape
    groups[group].addObject(obj)
    if obj.ViewObject: obj.ViewObject.ShapeColor=tuple(int(color[i:i+2],16)/255 for i in (0,2,4))
    v,t=shape.tessellate(.24)
    meshes.append(dict(group=group,name=name,color=color,v=[list(p) for p in v],t=t))
def board(group,name,x,y,z,w,h,color="26776B"):
    add(group,name,rounded(x,y,z,w,h,1.6,1.2),color)
    add(group,name+" package envelope",box(x+w*.23,y+h*.30,z+1.6,w*.54,h*.40,2.5),"384450")
def socket(group,name,outer,void,color="AEBBC6"):
    add(group,name,outer.cut(void),color)
shell=rounded(0,0,0,width,height,depth-4,9).cut(rounded(wall,wall,wall,width-2*wall,height-2*wall,depth,6))
for x in usb_x: shell=shell.cut(box(x,-1,46,16,6,9))
shell=shell.cut(box(usb_c_x,-1,46,12,6,6))
for y in jack_y: shell=shell.cut(box(width-5,y,48,7,17,16))
for x in radio_x: shell=shell.cut(cyl(x,height-5,73,3.8,7,(0,1,0)))
for x in rail_x: shell=shell.cut(box(x,height-5,26,77,7,9))
add("Housing","Base and panel openings",shell,"56697C")
lid=rounded(0,0,106,width,height,4,9).cut(box(41,30,105,158,95,7))
add("Display lid","Removable front bezel",lid,"485C70")
add("Display lid","Display electronics envelope",box(32,23,100,176,109,5.7),"264B4B")
add("Display lid","Screen active area proposal",box(41,30,105.7,158,95,2.8),"24485C")
for i,x in enumerate(usb_x):
    socket("Bottom USB","USB-A "+str(i+1),box(x,.1,46,16,16,9),box(x+1,-1,47,14,13,7))
    add("Bottom USB","Contact tongue "+str(i+1),box(x+2,1,48,12,9,1.3),"347C90")
socket("Bottom USB","USB-C panel receptacle",box(usb_c_x,.1,46,12,14,6),box(usb_c_x+1,-1,47,10,11,4))
add("Bottom USB","USB-C tongue",box(usb_c_x+2,1,48.4,8,8,.8),"4D5266")
for i,y in enumerate(jack_y):
    socket("Right Ethernet",["Pi LAN panel extension","Auxiliary LAN 1 reserve","Auxiliary LAN 2 reserve"][i],box(216,y,48,24,17,16),box(223,y+1.5,50,19,14,11))
for i,x in enumerate(radio_x):
    name=["ESP32-C5 A","ESP32-C5 B","nRF24 PA LNA","nRF24 optional","CC1101 optional","SX1262 optional"][i]
    board("Top radio row",name,x-9,109,69,18,39)
    add("Antennas",name+" antenna feed",cyl(x,148,73,3.6,13,(0,1,0)),"C29553")
    add("Antennas",name+" whip placeholder",cyl(x,161,73,2.6,31,(0,1,0)),"3D4959")
for i,x in enumerate(rail_x):
    socket("Top GPIO rails","GPIO connector bank "+str(i+1),box(x,145,26,77,10,9),box(x+2,148,27.3,73,9,6.4),"354150")
    # Illustrative contacts only; spacing and connector family remain open.
    for dx in range(5,75,4):
        add("Top GPIO rails","Concept contact",box(x+dx,149,30,.8,5,.8),"D1A14F")
px,py,pz=122,30,63
pi=rounded(px,py,pz,85,56,1.6,3)
for x in [3.5,61.5]:
    for y in [3.5,52.5]: pi=pi.cut(cyl(px+x,py+y,pz-1,1.35,4))
add("Raspberry Pi","Pi 4B board",pi,"378F68")
for yc,name in [(9,"USB 2 stack"),(27,"USB 3 stack"),(45.75,"Native Ethernet")]:
    shape=box(px+71,py+yc-7,pz+1.6,16,14,15)
    for dz in ([3,10] if yc<30 else [4]):
        shape=shape.cut(box(px+77,py+yc-5.8,pz+dz,12,11.6,4.5 if yc<30 else 9))
    add("Raspberry Pi",name,shape,"A6B2BC")
add("Raspberry Pi","40-pin header envelope",box(px+9,py+48,pz+1.6,51,5,8),"2E3744")
add("Raspberry Pi","Processor envelope",box(px+29,py+19,pz+1.6,15,15,2),"ACB5B4")
add("Raspberry Pi","microSD socket underside",box(px,py+21,pz-2,14,14,2),"A5B0BD")
add("Raspberry Pi","microSD service direction",box(px-4,py+22,pz-1.8,12,12,1),"424B58")
board("Controllers","ESP32-S3",14,30,65,47,22)
board("Controllers","RP2350",14,65,65,47,22,"397290")
board("USB hub","Powered USB hub",68,31,62,46,28,"497B96")
for x,y,name in [(69,71,"GNSS"),(94,71,"RTC"),(67,90,"NFC"),(94,90,"Audio")]:
    board("Accessory reserves",name,x,y,61,20,15,"578E99")
add("Battery","Protected battery pack envelope",rounded(27,36,9,146,63,21,5),"BA8B4F")
doc.recompute()
doc.saveAs(str((out/"GREYHAT-C.FCStd").resolve()))
parts=[obj for obj in doc.Objects if obj.TypeId=="Part::Feature"]
import Import
Import.export(parts,str((out/"GREYHAT-C.step").resolve()))
(cache/"geometry.json").write_text(json.dumps(meshes))
