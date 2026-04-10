vel = 3;
velh = 0;
velv = 0;
gravi = 0.3;

movement_player = function(){
    var _right    = keyboard_check(ord("D"));
    var _left     = keyboard_check(ord("A"));
    var _up       = keyboard_check_pressed(ord("W"));
    var _down     = keyboard_check(ord("S"));
    
    velh = (_right - _left)*vel;
    velv += gravi;
    
    if(place_meeting(x + velh, y, obj_collision)){
        while(!place_meeting(x + sign(velh), y, obj_collision)) {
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
    
    y += velv;
    
    if(place_meeting(x, y + 1, obj_collision) && _up){
        velv = 0;
        velv -= 6;
    }
}