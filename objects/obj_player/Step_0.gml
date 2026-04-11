movement_player();
shooter();

if(alarm[0] < 0 && global.is_death){
    alarm[0] = 180;
}