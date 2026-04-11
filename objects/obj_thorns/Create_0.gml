collision = function (){
    if(place_meeting(x, y, obj_player)){
        if(instance_place(x, y, obj_player)) {
        	with (obj_player) {
            	death_player();
            }
        }
    }
}