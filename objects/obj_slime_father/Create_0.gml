vel = choose(-1, 1);
velh = 0;
velv = 0;
gravi = 0.3;
outside = false;
death = false;

movement_slime = function(){
   
    if(global.can_start) exit; 
    velh = vel;
    velv += gravi;
    
    if(place_meeting(x + velh, y, obj_collision)){
        vel *= -1;
    }
    
    if(place_meeting(x + velh, y, obj_slime_father)){
        vel *= -1;
    }
    
    if(place_meeting(x + velh, y, obj_collision)){
        while(!place_meeting(x + sign(velh), y, obj_collision)) {
        	x += sign(velh);
        }
        velh = 0;
    }
    
    if(place_meeting(x + velh, y, obj_slime_father)){
        while(!place_meeting(x + sign(velh), y, obj_slime_father)) {
        	x += sign(velh);
        }
        velh = 0;
    }
    
    x += velh;
    
    if(place_meeting(x, y + velv, obj_collision)){
        while(!place_meeting(x, y + sign(velv), obj_collision)) {
        	y += sign(velv);
        }
        velv = 0;
    }
    
    if(place_meeting(x, y + velv, obj_slime_father)){
        while(!place_meeting(x, y + sign(velv), obj_slime_father)) {
        	y += sign(velv);
        }
        velv = 0;
    }
    
    y += velv;
    
}