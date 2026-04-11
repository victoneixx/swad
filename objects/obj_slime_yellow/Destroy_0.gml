// Inherit the parent event
event_inherited();

instance_create_layer(x, y - 4, layer, obj_slime_item);
var _death = instance_create_layer(x, y - 8, layer, obj_slime_death);
_death.sprite_index = spr_slime_yellow;
score += 200;