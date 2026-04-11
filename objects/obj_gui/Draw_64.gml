var _myfont = font_add_sprite_ext(spr_font, global.my_font, 0, 0);
draw_set_font(_myfont);

draw_set_halign(0);
draw_set_valign(0);

var _scl = 1;

var _score_txt = string_format(score, 6, 0);
var _score = string_replace_all(_score_txt, " ", "0");

var _health_txt = string_format(health, 2, 0);
var _health = string_replace_all(_health_txt, " ", "0");

draw_text_ext_transformed(2, 2, "MARCOS", 0, 9999, _scl, _scl, 0);
draw_text_ext_transformed(2, 16, _score, 0, 9999, _scl, _scl, 0);

draw_set_halign(1);
draw_set_valign(0);

var _coin_txt = string_format(global.coins, 2, 0);
var _coin = string_replace_all(_coin_txt, " ", "0");

draw_text_ext_transformed(gui_h/2-70, 2, "COIN", 0, 9999, _scl, _scl, 0);
draw_text_ext_transformed(gui_h/2-70, 16, _coin, 0, 9999, _scl, _scl, 0);

draw_text_ext_transformed(gui_h/2, 2, "LEVEL", 0, 9999, _scl, _scl, 0);
draw_text_ext_transformed(gui_h/2, 16, "1-1", 0, 9999, _scl, _scl, 0);

var _ammo_txt = string_format(global.ammo, 3, 0);
var _ammo = string_replace_all(_ammo_txt, " ", "0");

draw_text_ext_transformed(gui_h/2+70, 2, "AMMO", 0, 9999, _scl, _scl, 0);
draw_text_ext_transformed(gui_h/2+70, 16, _ammo, 0, 9999, _scl, _scl, 0);

draw_set_halign(2);
draw_set_valign(0);

var _time_txt = string_format(global.timer, 3, 0);
var _time = string_replace_all(_time_txt, " ", "0");

draw_text_ext_transformed(gui_h-2, 2, "TIME", 0, 9999, _scl, _scl, 0);
draw_text_ext_transformed(gui_h-2, 16, _time, 0, 9999, _scl, _scl, 0);

draw_set_halign(0);
draw_set_valign(0);
draw_set_font(-1);