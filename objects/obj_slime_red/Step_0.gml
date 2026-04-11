// Inherit the parent event
event_inherited();

if(place_meeting(x, y, obj_player)){
    with (obj_player) {
        	death_player();
    }
}