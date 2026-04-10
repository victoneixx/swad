vel = 1;
velv = 0;
gravi = 0.2;

movement_bullet = function(){
    velv += gravi;
    
    if(place_meeting(x + sign(direction), y, obj_collision)){
       instance_destroy(); 
       show_debug_message("TCHAO!!!");
    }
    
    
    if(place_meeting(x, y + velv, obj_collision)){
        while(!place_meeting(x, y + sign(velv), obj_collision)) {
        	y += sign(velv);
        }
        velv = 0;
    }
    
    y += velv;
    
    if(place_meeting(x, y + 1, obj_collision)){
        velv = 0;
        velv -= 3;
        velv = lerp(velv, 0, 0.3);
    }
}