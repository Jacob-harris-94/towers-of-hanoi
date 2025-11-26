module chamfered_ring(r_out, r_in, h, chamfer){
	wall = r_out - r_in;
	rotate_extrude(){
		translate([r_in + wall/2, 0, 0]){
			hull(){
				square([wall-chamfer, h], center=true);
				square([wall, h-chamfer], center=true);
			}
		}
	}
}

translate([100,0,0])
for (dout = [22, 20, 18, 16, 14, 12]){
	translate([(dout-10)*12, 0, 0]){
		chamfered_ring(dout/2, 6/2, 5, 1.5);
	}
}

hull(){
	chamfered_ring(30/2,0,5,2);
	//translate([20,0,0]) chamfered_ring(30/2,0,5,1);
	translate([40,0,0]) chamfered_ring(30/2,0,5,2);
}

for (ii = [0:2]){
	translate([ii*20,0,0])
		hull(){
			cylinder(h=30, d=5);
			translate([0,0,30]) sphere(d=5);
		}
}

$fn = $preview ? 32 : 128;




