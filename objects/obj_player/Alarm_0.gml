global.is_death = false;
if(global.ckp_x != 0 && global.ckp_y != 0){
	obj_player.x = global.ckp_x;
	obj_player.y = global.ckp_y;
} else {
	x = xstart;
	y = ystart;
}
with (obj_slime_father) {
	outside = false;
}
gravity = 0;
hspeed = 0;
vspeed = 0;
