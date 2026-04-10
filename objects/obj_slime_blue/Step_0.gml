// Inherit the parent event
event_inherited();

if(place_meeting(x, y+4, obj_player)){
    var _player = instance_place(x, y+4, obj_player);
    
    if(_player.velv > 0){
        def--;
        _player.velv = 0;
        _player.velv -= 6;
        if(def <= 0){
            instance_destroy();
        }
    } else {
    	game_restart();
    }
    
}