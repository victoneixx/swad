// Inherit the parent event
event_inherited();

if(place_meeting(x, y+1, obj_player)){
    var _player = instance_place(x, y+1, obj_player);
    
    if(_player.velv > 0){
        _player.velv = 0;
        instance_destroy();
        _player.velv -= 6;
    } else {
    	game_restart();
    }
    
}