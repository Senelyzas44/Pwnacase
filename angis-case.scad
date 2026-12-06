// Millimeters. "tray" and "bezel" export in their print orientations.
part = "assembly"; // [assembly,tray,bezel]

// Estimated from the photos. Measure the stack at its widest points.
stack_length = 71.0;
stack_width = 32.0;
stack_height = 26.0;
side_clearance = 0.55;
vertical_clearance = 0.85;
screen_length = 61.0;
screen_width = 25.0;
screen_x = 0;
screen_y = 0;

$fn = 48;
eps = 0.04;
floor_thickness = 2.4;
bezel_thickness = 2.8;
inner_x = stack_length + 2 * side_clearance;
inner_y = stack_width + 2 * side_clearance;
outer_x = inner_x + 13.6;
outer_y = inner_y + 7.2;
tray_height = floor_thickness + stack_height + vertical_clearance;
screw_x = inner_x/2 + 2.85;
screw_y = inner_y/2 - 1.6;

module clipped_rectangle(w, d, c) {
    polygon([
        [-w/2+c,-d/2], [w/2-c,-d/2], [w/2,-d/2+c], [w/2,d/2-c],
        [w/2-c,d/2], [-w/2+c,d/2], [-w/2,d/2-c], [-w/2,-d/2+c]
    ]);
}

module case_outline(inset = 0) {
    // Smooth the vertices of the clipped outline while keeping its flat faces.
    offset(r=1.6-inset) offset(delta=-1.6)
        clipped_rectangle(outer_x, outer_y, 3.5);
}

module body(height) {
    linear_extrude(height) case_outline();
}

module screen_outline(flare = 0) {
    offset(r=1.5+flare) square([screen_length-3, screen_width-3], center=true);
}

function roll_in(radius, step, steps) =
    radius - sqrt(max(0, radius*radius - pow(radius*step/steps,2)));

module bezel_blank() {
    radius = 0.9;
    steps = 6;
    union() {
        linear_extrude(bezel_thickness-radius)
            case_outline();
        for (step=[0:steps-1]) hull() {
            for (i=[step,step+1])
                translate([0,0,bezel_thickness-radius+radius*i/steps-eps])
                    linear_extrude(eps)
                        case_outline(roll_in(radius,i,steps));
        }
    }
}

module display_cutout() {
    radius = 0.65;
    steps = 6;
    translate([0,0,-eps])
        linear_extrude(bezel_thickness+2*eps) screen_outline();
    for (step=[0:steps-1]) hull() {
        for (i=[step,step+1])
            translate([0,0,bezel_thickness-radius+(radius+eps)*i/steps-eps])
                linear_extrude(eps)
                    screen_outline(roll_in(radius,i,steps));
    }
}

module at_screws() {
    for (x = [-screw_x, screw_x], y = [-screw_y, screw_y])
        translate([x,y,0]) children();
}

module side_grip() {
    // Chamfered recess, open to the tray rim for support-free printing.
    rotate([90,0,0]) linear_extrude(1.25)
        polygon([[-0.9,0],[0.9,0],[1.55,0.65],[1.55,29],[-1.55,29],[-1.55,0.65]]);
}

// The upper corners reduce the unsupported span over each port.
module port_profile(w, bottom, top, bevel) {
    polygon([[-w/2,bottom],[w/2,bottom],[w/2,top-bevel],
             [w/2-bevel,top],[-w/2+bevel,top],[-w/2,top-bevel]]);
}

module snake_side() {
    // Points traced in the coordinate system of the supplied artwork.
    difference() {
        polygon([[368,16],[318,16],[207,45],[192,52],[103,158],
                 [156,277],[284,350],[296,363],[326,433],[341,456],
                 [341,406],[352,397],[368,403],[384,397],[397,406],
                 [397,456],[411,433],[441,363],[453,350],[578,277],
                 [629,158],[543,52],[528,45],[418,16]]);
        polygon([[368,11],[315,17],[270,64],[310,186],[330,225],
                 [345,282],[368,286],[391,282],[406,225],[426,186],
                 [465,64],[421,17]]);
        for (dir = [-1,1]) translate([368,0]) scale([dir,1])
            translate([-368,0]) {
                polygon([[205,103],[162,161],[191,263],[282,300],
                         [299,321],[298,278],[179,158]]);
                polygon([[318,344],[340,367],[333,376],[319,363]]);
            }
    }
    polygon([[315,21],[420,21],[451,65],[408,101],[327,101],[284,65]]);
    polygon([[291,89],[324,111],[410,111],[444,89],[432,131],
             [397,159],[340,159],[303,131]]);
    polygon([[315,156],[337,170],[399,170],[421,156],[410,196],
             [381,217],[355,217],[326,196]]);
    polygon([[338,218],[354,228],[381,228],[397,218],
             [388,286],[368,301],[348,286]]);
    for (dir = [-1,1]) translate([368,0]) scale([dir,1])
        translate([-368,0])
            polygon([[185,311],[252,351],[281,476],[306,543],[275,514]]);
    polygon([[369,410],[385,486],[392,500],[399,542],
             [369,499],[339,542],[345,502],[352,487]]);
}

module snake_logo() {
    // Face outward on the underside. Widen very fine channels for FDM.
    scale(29/526) translate([-366,-279.5,0])
        offset(delta=-2) snake_side();
}

module tray() {
    difference() {
        body(tray_height);
        translate([-inner_x/2,-inner_y/2,floor_thickness])
            cube([inner_x, inner_y, tray_height]);
        // A center rib separates the two adjacent ports from the third.
        translate([-19,-inner_y/2+1,0]) rotate([90,0,0])
            linear_extrude((outer_y-inner_y)/2+1+eps)
                port_profile(31, floor_thickness+2.7, floor_thickness+20.2, 5);
        translate([20.5,-inner_y/2+1,0]) rotate([90,0,0])
            linear_extrude((outer_y-inner_y)/2+1+eps)
                port_profile(29, floor_thickness+2.7, floor_thickness+20.2, 5);
        for (dir = [-1,1])
            scale([dir,1,1]) translate([inner_x/2-eps,0,0])
                rotate([90,0,90]) linear_extrude((outer_x-inner_x)/2+2)
                    port_profile(18, floor_thickness+0.2, floor_thickness+22.4, 4);
        translate([0,0,-eps]) linear_extrude(0.65+eps) snake_logo();
        for (x = [-25,-20,-15,15,20,25])
            translate([x,outer_y/2+eps,12]) side_grip();
        // Floor vents over two rows, clear of the screw lands.
        for (x = [-29,-24,-19,19,24,29], y = [-7,7])
            translate([x-0.8,y-4,-eps]) cube([1.6,8,floor_thickness+2*eps]);
        at_screws()
            translate([0,0,tray_height-8])
                cylinder(h=8+eps,d=2.2);
        at_screws()
            translate([0,0,tray_height-0.8])
                cylinder(h=0.8+eps,d1=2.2,d2=2.9);
    }
}

module bezel() {
    difference() {
        bezel_blank();
        translate([screen_x,screen_y,0]) display_cutout();
        at_screws() translate([0,0,-eps])
            cylinder(h=bezel_thickness+2*eps,d=2.95);
        // Flat-head M2.5 seats.
        at_screws() translate([0,0,bezel_thickness-1.25])
            cylinder(h=1.25+eps,d1=2.95,d2=5.1);
        for (x = [-29,-24,24,29])
            translate([x-1.25,(outer_y+screen_width)/4-0.9,bezel_thickness-0.6])
                linear_extrude(0.6+eps)
                    polygon([[0,0],[1.2,0],[2.5,1.8],[1.3,1.8]]);
    }
}

if (part == "tray") tray();
if (part == "bezel")
    translate([0,0,bezel_thickness]) rotate([180,0,0]) bezel();
if (part == "assembly") {
    color("#373c34") tray();
    color("#59604d") translate([0,0,tray_height]) bezel();
}
