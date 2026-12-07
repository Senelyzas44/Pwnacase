# Pwnagotchi case

The tray and bezel STLs are in millimeters and are already oriented for printing. The front preview includes an illustrative e-paper display and screws. The rear preview shows the underside and ventilation slots. The bezel underside preview shows the retaining rails.

| Feature | Size |
| --- | --- |
| Estimated hardware envelope | 71 × 32 × 26 mm |
| Tray interior | 72.1 × 33.1 mm |
| Clearance from tray floor to bezel underside | 26.85 mm |
| Centered display opening | 61 × 25 mm at the narrowest point |
| Exterior | 85.7 × 40.3 × 32.05 mm |

The Raspberry Pi Zero W PCB measures 65 × 30 mm. It fits within the 72.1 × 33.1 mm cavity. The complete PiSugar clone, display, header, battery and wiring must fit within the estimated 71 × 32 × 26 mm target to retain the intended clearance. The clone's exact dimensions and plug positions were estimated from photos.

The bezel has rounded outline corners, a 0.9 mm outer edge radius and a 0.65 mm screen lip radius on the exposed face. Use the heat-set insert tray with the M2 bezel.

## Bezel with retaining rails

The rails extend 2.5 mm below the bezel. The nominal opening between them is 70.0 × 31.0 mm, with a tapered lead-in and a gap in both end rails for the flex cable. The opening is sized for the rigid plate near the top of the stack, based on the photo.

Before tightening the screws, lower the bezel by hand. It should seat flush without pinching glass or trapping the ribbon. Measure the rigid plate across the points where the rails touch. Adjust `retainer_width` and `retainer_length` in OpenSCAD if needed, allowing about 0.2–0.4 mm of total running clearance after accounting for your printer. These rails limit movement in the plane of the display. If the stack still moves vertically, add a thin nonconductive foam shim at a rigid rear plate edge and keep pressure off the display and battery.

## Print and assemble

1. Compare the cavity, screen opening and connector access with your assembled hardware. Measure across the widest plates, any protruding screws and the wiring. Screen placement and port clearance were estimated from the photos. To tune the fit, edit the dimensions at the top of the OpenSCAD file, select the part, render with F6 and export the STL.
2. Start with PETG, a 0.4 mm nozzle, 0.2 mm layers and three perimeters. Slice both STLs in their supplied orientation. The bezel prints exterior face down. Check the bridges over the port windows and the bezel screw holes in your slicer's layer preview. The parts are designed to print without supports.
3. Place the hardware in the tray with the display facing the bezel and the long connector row facing the two long-side access windows. If the stack moves, add thin, nonconductive foam shims where they bear on rigid plate edges. Keep pressure off the display glass and battery.
4. Use four M2 × 6 mm pan-head machine screws (M2 × 0.4 thread). The bezel has 2.3 mm straight clearance holes. Install four brass M2 × 0.4 heat-set inserts flush with the tray rim. The blind bores are 2.5 mm in diameter and 6 mm deep. Choose inserts with a manufacturer-recommended 2.5 mm bore and a length shorter than 6 mm. Let the inserts cool before tightening the screws by hand. The heads sit above the bezel. Check your cable plugs in the access openings before tightening the bezel.

[Tray STL](angis-tray.stl) · [Bezel STL](angis-bezel.stl) · [OpenSCAD model](angis-case.scad) · [Front preview](angis-case-preview.jpg) · [Rear preview](angis-rear-preview.jpg) · [Retaining rails preview](angis-bezel-underside.jpg)
