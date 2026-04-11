global.is_death = false;
instance_create_layer(48, 0, layer, obj_screen_loading);
with (obj_slime_father) {
	outside = false;
}
room_restart();
x = xstart;
y = ystart;
gravity = 0;
hspeed = 0;
vspeed = 0;
