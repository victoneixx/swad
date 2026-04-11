global.my_font = "!#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\]^_ abcdefghijklmnopqrstuvwxyz{|}~";
global.is_death = false;
global.can_start = true;
global.coins = 0;
global.timer = 0;
global.ammo = 0;
global.ckp_x = 0;
global.ckp_y = 0;
health = 3;


function death_player(){
    if(global.is_death) exit;
        
    global.is_death = true;
    gravity = 0.3;
    vspeed -= 6;
    health--;
}