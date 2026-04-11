vel = 3;
velh = 0;
velv = 0;
gravi = 0.3;
direc = 0;
del = 0;


movement_player = function(){
    var _right    = keyboard_check(ord("D"));
    var _left     = keyboard_check(ord("A"));
    var _up       = keyboard_check_pressed(ord("W"));
    var _down     = keyboard_check(ord("S"));
    
    velh = (_right - _left)*vel;
    velv += gravi;
    
    if(global.is_death) exit;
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


shooter = function (){
    
    if(keyboard_check(ord("D"))){
        direc = 0;
    } else if (keyboard_check(ord("A"))) {
    	direc = 2;
    }
    
    if(del > 0) del--;
    if(keyboard_check_pressed(vk_space) && del <= 0 && global.ammo > 0){
        var _bullet = instance_create_layer(x, y - 16, layer, obj_slime_bullet);
        _bullet.speed = 4;
        _bullet.direction = 90*direc;
        global.ammo--;
        del = 30;
    }
    show_debug_message(del);
    
}

