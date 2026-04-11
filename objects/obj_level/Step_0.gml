if(keyboard_check_released(vk_escape)) game_end();
if(keyboard_check_released(ord("R"))) game_restart();
if(keyboard_check_released(ord("R"))) global.is_death = false;
     
health = clamp(health, 0, 99);
score = clamp(score, 0, 999999);
global.ammo = clamp(global.ammo, 0, 100);
global.coins = clamp(global.coins, 0, 99);

if(global.coins >= 99){
    global.coins = 0;
    health++;
}

if((!global.can_start || !global.is_death) && alarm[0] < 0){
    alarm[0] = 60;
}